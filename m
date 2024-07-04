From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Thu, 04 Jul 2024 09:52:05 +0000
Message-ID: <322573.c2208574362@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2208574362
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I finally have a working version. I don't think it's pretty but it seems to work - the derivation is below.

Points:
- the main point was to elf patch the `workerd` binary
- elf patching also patches quite a few other binaries that it found under the `node_modules` directory - perhaps some of these can be removed
- I had to add a few libraries to support the elf patching - I took this from #238886 but also had to add `musl` and `xorg.libX11` as these were required by some of the binaries which were found
- I also found that I needed to copy another directory from source (`workers-tsconfig`)
- I bumped to 3.63 which only required changing a couple of hashes, which was nice

Things which should be done here:
- testing - it seems to work for my context, but I definitely don't use all of the functionality of `wrangler` so perhaps it still breaks in places
- review the dependencies for `wrangler` and `miniflare` to see if they point at some other directories which should be copied across (ie ones which are not versioned but have relative paths within the source repo)
- add support for other systems - as I'm on nixos, I just focused on patching for x86_64 but this might need to be generalized; there is explicit consideration of different systems in #238886
- see if some of the content which is brought in by the `pnpm.fetchDeps` can be removed somehow - there seem to be many duplicate packages (with different versions)

We should prob get some feedback from others in the nix community regarding whether this approach (which I'm pretty sure we can make work) is too ugly/hacky etc - it's certainly not an easy general solution to `pnpm` monorepo projects.

Would love to have your feedback @dezren39 !

![image](https://github.com/NixOS/nixpkgs/assets/540360/b0054650-6e85-4685-ab15-1fb8ede7dbfb)

```
{
  lib,
  pkgs,
  stdenv,
  fetchFromGitHub,
  pnpm_9,
  nodejs,
  npmHooks,
  writeScriptBin,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "wrangler";
  version = "3.63.0";

  src = fetchFromGitHub {
    owner = "cloudflare";
    repo = "workers-sdk";
    rev = "wrangler@${finalAttrs.version}";
    # hash = "sha256-X4iIkvSn85fkRggmIha2kRlW0MEwvzy0ZAmIb8+LpZQ=";
    hash = "sha256-lctvXOFs7/Lz8oQ4Xn+CUOnxX+qPVUrKeWDpLGXd6Zo=";
  };

  buildInputs = [ 
    pkgs.llvmPackages.libcxx 
    pkgs.llvmPackages.libunwind 
    pkgs.musl
    pkgs.xorg.libX11
  ] ++ lib.optional stdenv.isLinux pkgs.autoPatchelfHook;

  nativeBuildInputs = [
    nodejs
    pnpm_9.configHook
    pkgs.autoPatchelfHook
  ]; 

  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src;
    #hash = "sha256-XTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";
    hash = "sha256-ylbJubwPUy8vNdSbssFojl6m2qf6mnFN6tpA0w2X9tU=";
  };

  preBuild = ''
    addAutoPatchelfSearchPath lib/node_modules/.pnpm/@cloudflare+workerd-linux-64@1.20240620.1/node_modules/@cloudflare/workerd-linux-64/bin/ 
  '';

  # @cloudflare/vitest-pool-workers wanted to run a server as part of the build process 
  # so I simply removed it 
  postBuild = ''
    rm -fr packages/vitest-pool-workers
    NODE_ENV="production" pnpm --filter miniflare run build
    NODE_ENV="production" pnpm --filter wrangler run build
    # pnpm --offline deploy --frozen-lockfile  --ignore-script  --filter=bash-language-server server-deploy
  '';

  # this was taken from a previous script which was generated somehow
  wranglerScript = pkgs.writeText "wrangler" ''
        #!/bin/sh
        basedir=$(dirname "$(echo "$0" | sed -e 's,\\,/,g')")

        case `uname` in
            *CYGWIN*) basedir=`cygpath -w "$basedir"`;;
        esac

        if [ -z "$NODE_PATH" ]; then
          export NODE_PATH="WRANGLER_PATH/lib/node_modules:WRANGLER_PATH/lib/packages/wrangler/node_modules"
        else
          export NODE_PATH="WRANGLER_PATH/lib/node_modules:WRANGLER_PATH/lib/packages/wrangler/node_modules:$NODE_PATH"
        fi
        if [ -x "$basedir/node" ]; then
          exec "$basedir/node"  "WRANGLER_PATH/lib/packages/wrangler/bin/wrangler.js" "$@"
        else
          exec node  "WRANGLER_PATH/lib/packages/wrangler/bin/wrangler.js" "$@"
        fi
      '';

  # I'm sure this is suboptimal but it seems to work. Points:
  # - when build is run in the original repo, no specific executable seems to be generated; you run the resulting build with pnpm run start 
  # - this means we need to add a dedicated script - perhaps it is possible to create this frok the workers-sdk dir, but I don't know how to do this
  # - the bulid process builds a version of miniflare which is used by wrangler; for this reason, the miniflare package is copied also
  # - pnpm stores all content in the top-level node_modules directory, but it is linked to from a node_modules directory inside wrangler
  # - as they are linked via symlinks, the relative location of them on the filesystem should be maintained
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/lib $out/lib/packages/wrangler
    cp -r node_modules $out/lib
    cp -r packages/wrangler/bin $out/lib/packages/wrangler
    cp -r packages/wrangler/wrangler-dist $out/lib/packages/wrangler
    cp -r packages/wrangler/node_modules $out/lib/packages/wrangler
    cp -r packages/wrangler/templates $out/lib/packages/wrangler
    cp -r packages/wrangler/templates $out/lib/packages/wrangler
    cp -r packages/miniflare $out/lib/packages
    cp -r packages/workers-tsconfig $out/lib/packages
    cp $wranglerScript $out/bin/wrangler
    chmod a+x $out/bin/wrangler
    substituteInPlace $out/bin/wrangler --replace-warn /bin/sh ${pkgs.bash}/bin/sh
    substituteInPlace $out/bin/wrangler --replace-warn WRANGLER_PATH $out 
  '';

})
```
