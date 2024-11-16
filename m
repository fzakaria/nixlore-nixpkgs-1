From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sat, 16 Nov 2024 20:34:32 +0000
Message-ID: <354304.rc1845234941@nixpkgs.nixlore.dev>
In-Reply-To: <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845234941
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -58,13 +69,16 @@ rustPlatform.buildRustPackage rec {
>    passthru = {
>      updateScript = nix-update-script { };
>      # FIXME: Pass overrided `rust-analyzer` once `buildRustPackage` also implements #119942
> -    tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };
> +    # tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };

Please add a `FIXME` comment with a link to this issue to explain why it is disabled.
