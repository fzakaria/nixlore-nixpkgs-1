From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: markmap-cli
Date: Fri, 28 Feb 2025 20:32:57 +0000
Message-ID: <385819.c2691498867@nixpkgs.nixlore.dev>
In-Reply-To: <385819@nixpkgs.nixlore.dev>
References: <385819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385819#issuecomment-2691498867
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  lib,
  pnpm_9,
  fetchFromGitHub,
  stdenv,
  makeWrapper,
  nodejs_22,
}:

let
  nodejs = nodejs_22;
  pnpm = pnpm_9.override { inherit nodejs; };
in
stdenv.mkDerivation rec {
  pname = "markmap-cli";
  version = "latest";

  src = fetchFromGitHub {
    owner = "markmap";
    repo = "markmap";
    rev = "master";
    hash = "sha256-iQbR4jZqk3Dczof5zTMLXNTDVhpD3FEwBo47yF+6iT8=";
  };

  pnpmDeps = pnpm.fetchDeps {
    inherit pname version src;
    hash = "sha256-pMtpWrtWc/uCeJoYw/qq0WfaOg7yDNX9eShut2kPQIs=";
  };

  nativeBuildInputs = [
    nodejs
    makeWrapper
    pnpm.configHook
  ];

  buildPhase = ''
    runHook preBuild
    cd packages/markmap-cli
    pnpm build
    pnpm prune --prod --ignore-scripts
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    cd packages/markmap-cli
    mkdir -p $out/lib/node_modules/markmap-cli
    cp -r -t $out/lib/node_modules/markmap-cli dist node_modules package.json
    mkdir -p $out/bin
    makeWrapper '${nodejs}/bin/node' "$out/bin/markmap" \
      --add-flags "$out/lib/node_modules/markmap-cli/dist/cli.js" \
      --chdir "$out/lib/node_modules/markmap-cli" \
      --set NODE_ENV production
    runHook postInstall
  '';

  meta = with lib; {
    description = "Command-line tool for generating interactive mindmaps from Markdown";
    homepage = "https://markmap.js.org";
    license = licenses.mit;
    maintainers = [ "you" ];
    platforms = platforms.linux;
    mainProgram = "markmap";
  };
}
```
