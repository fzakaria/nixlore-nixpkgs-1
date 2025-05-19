From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: importNpmLock config hook fails because "cache mode is 'only-if-cached' but no cached response is available"
Date: Mon, 19 May 2025 13:07:29 +0000
Message-ID: <408720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408720
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the title suggests I'm trying to build a javascript package (vue3 + vite) to run builds for our CI.  Since the source is always the local repository the package derivation isn't very complicated:

```nix
stdenv.mkDerivation rec {
  name = "ratman-dashboard";
  version = "0.0.0-dev";
  src = ../../../ratman/dashboard;

  npmDeps = importNpmLock {
    npmRoot = src;
  };

  nativeBuildInputs = [
    nodejs
    importNpmLock.npmConfigHook
    npmHooks.npmBuildHook
  ];

  npmBuildScript = "build";

  installPhase = ''
    mkdir -p $out
    cp -Rv dist/ $out
  '';
}
```

The nix build log gives a bit of information which package caused the failure:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pj6hiz6n2x5xf1paq2pw8a5s0bkm5pk6-dashboard
source root is dashboard
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing npmConfigHook
Configuring npm
Installing patched package.json/package-lock.json
Installing dependencies
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/@intlify%2fmessage-compiler failed: cache mode is 'only-if->
npm error A complete log of this run can be found in: /build/.npm/_logs/2025-05-19T12_56_01_059Z-debug-0.log

ERROR: npm failed to install dependencies
```

But when checking the patched `package-lock.json` from the build directory it shows all the package paths having been replaced with paths to `/nix/store`, including the package that allegedly wasn't cached:

```
$ cat /tmp/nix-build-ratman-dashboard.drv-1/dashboard/package-lock.json | json_pp | rg "node_modules/@intlify/message-compiler" -A15 | rg "resolved"
Duplicate specification "V" for option "v"
         "resolved" : "file:/nix/store/dr438ai7w3jm32il35dbirqvy696lkqv-message-compiler-11.1.3.tgz",
         "resolved" : "file:/nix/store/9iffmk0djv16c1s67zljizza9bnskp11-message-compiler-10.0.7.tgz",
```

The npm log doesn't show much more info: it's trying to fetch from `https://registry.npmjs.org/@intlify%2fmessage-compiler` which fails. Idk if it's suspicious that it lists a path to npmjs.org instead of `/nix/store` or maybe that's a red herring 🤷🏻 

I've also run https://github.com/jeslie0/npm-lockfile-fix on my lockfile which did not fix the issue (it seems like all packages have an 'integrity' attribute, the only thing that tool did was add a newline at the end of the file.

If you need more information, let me know.

(@ nixpkgs maintainers, please feel free to change the title of the issue to something more accurate, I didn't really know what to call it 😅)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408720
