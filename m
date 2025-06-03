From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Tue, 03 Jun 2025 00:12:57 +0000
Message-ID: <413395.rc2122365483@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122353224@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122353224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2122365483
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = ''
> +    cp -r ../lua .
> +  '';
> +
> +  meta = {
> +    description = "Index and navigate your code repository using vectorcode";
> +    homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim.md";

@dotlambda I think you meant to replace `main` instead of `docs`.

In any case, my opinion is that people should be using `src.rev` for github blob urls. Though it doesn't really matter IMO: the point is that it should work in one way or another.

But yeah, inheriting from the original package is fine too.
