From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 11:23:59 +0000
Message-ID: <352277.rc1845413680@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845413680
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,150 @@
> [...]
> -echo "Using neovimRequireCheckHook"
> -appendToVar preDistPhases neovimRequireCheckHook
> +# Main entry point: orchestrates discovery, require checks, and summary
> +neovimRequireCheckHook() {
> +    echo "Executing neovimRequireCheckHook"
> +
> +    # TODO: better way to skip checking?
> +    # Can we use a doCheck=false or some other way ?

looks like this comment got resolved
