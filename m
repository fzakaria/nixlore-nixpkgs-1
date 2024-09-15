From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: fix build with rust 1.80 and on darwin
Date: Sun, 15 Sep 2024 16:20:05 +0000
Message-ID: <341889.rc1760114523@nixpkgs.nixlore.dev>
In-Reply-To: <341889.patch.65b7be577ac9@nixpkgs.nixlore.dev>
References: <341889@nixpkgs.nixlore.dev> <341889.patch.65b7be577ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341889#discussion_r1760114523
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ls/package.nix b/pkgs/by-name/ll/llm-ls/package.nix
> @@ -19,21 +24,38 @@ rustPlatform.buildRustPackage {
> [...]
>  
> -  cargoHash = "sha256-Fat67JxTYIkxkdwGNAyTfnuLt8ofUGVJ2609sbn1frU=";
> +  cargoHash = "sha256-m/w9aJZCCh1rgnHlkGQD/pUDoWn2/WRVt5X4pFx9nC4=";
> +
> +  cargoPatches = [
> +    # https://github.com/huggingface/llm-ls/pull/102
> +    ./fix-time-compilation-failure.patch
> +    # https://github.com/huggingface/llm-ls/commit/479401f3a5173f2917a888c8068f84e29b7dceed

Not sure this comment is really doing much, given the URL (with .patch on the end) is the one used for fetchpatch.
