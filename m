From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 21:21:10 +0000
Message-ID: <343184.rc1772088812@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1772060404@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1772060404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1772088812
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-5chIz9uIKmwnZG1HjEjqZqoWi3aTmh51r5YJD21u2OE=";

```
nix-prefetch-github SilasMarvin lsp-ai --rev release/v0.7.0 --nix
let
  pkgs = import <nixpkgs> {};
in
  pkgs.fetchFromGitHub {
    owner = "SilasMarvin";
    repo = "lsp-ai";
    rev = "476a13ed2dfec064cc4bc8530ba432f30a9dfe9e";
    hash = "sha256-5chIz9uIKmwnZG1HjEjqZqoWi3aTmh51r5YJD21u2OE=";
  }
  ```
  Not sure why you are getting an error. I removed the rev has as requested [here](https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1770742519)

  It also builds fine
  ```
  nix-build -A lsp-ai
/nix/store/ryfgpjvvljl14a0kriml17fylqk7q5k1-lsp-ai-0.7.0
```
What command did you use?
