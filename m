From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: fix build with rust 1.80 and on darwin
Date: Sun, 15 Sep 2024 12:35:32 +0000
Message-ID: <341889.rc1760038643@nixpkgs.nixlore.dev>
In-Reply-To: <341889.patch.65b7be577ac9@nixpkgs.nixlore.dev>
References: <341889@nixpkgs.nixlore.dev> <341889.patch.65b7be577ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341889#discussion_r1760038643
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ls/package.nix b/pkgs/by-name/ll/llm-ls/package.nix
> @@ -19,21 +24,43 @@ rustPlatform.buildRustPackage {
> [...]
> -  cargoHash = "sha256-Fat67JxTYIkxkdwGNAyTfnuLt8ofUGVJ2609sbn1frU=";
> +  cargoHash = "sha256-m/w9aJZCCh1rgnHlkGQD/pUDoWn2/WRVt5X4pFx9nC4=";
> +
> +  cargoPatches = [
> +    # https://github.com/huggingface/llm-ls/pull/102
> +    (fetchpatch {
> +      name = "fix-time-compilation-failure.patch";
> +      url = "https://github.com/huggingface/llm-ls/commit/cb0a3da737d933614bcd011e91048f2009036d09.patch?full_index=1";

This is not a stable URL, as the commit is liable to be garbage collected if the PR is force pushed.  For unmerged PRs the patch file should be included in Nixpkgs.
