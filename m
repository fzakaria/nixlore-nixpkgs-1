From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 03 Jun 2024 08:09:18 +0000
Message-ID: <290715.c2144543728@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2144543728
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Scrumplex for you dedication :) I went over all the comments to the PR and everything looks good, besides [the issue I experienced with `bash-language-server`](https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2132073016) :disappointed: . I also tried this:

```nix
stdenv.mkDerivation (finalAttrs: {
  pname = "bash-language-server";
  version = "5.3.3";

  src = fetchFromGitHub {
    owner = "bash-lsp";
    repo = "bash-language-server";
    rev = "server-${finalAttrs.version}";
    hash = "sha256-4+imeVjosEspFhWzjtUp2IZx7aZIx56g8M03V3dEGVs=";
  };

  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src;
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    sourceRoot = "${finalAttrs.src.name}/server";
  };
```

And it failed with:

```
 EACCES  EACCES: permission denied, mkdir '/build/source/node_modules'
```

However, using:

```nix
  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src;
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    preInstall = ''
      cd server
    '';
  };
```

Didn't fail, and produced the same hash, and then the same issues as before. What do you think about that @Scrumplex ? Here's the source code for bash-language-server: https://github.com/bash-lsp/bash-language-server .
