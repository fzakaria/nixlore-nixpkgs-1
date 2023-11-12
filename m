From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withSmallJaDic flag
Date: Sun, 12 Nov 2023 22:47:25 +0000
Message-ID: <267017.rc1390499192@nixpkgs.nixlore.dev>
In-Reply-To: <267017.patch.d2c3b7799abc@nixpkgs.nixlore.dev>
References: <267017@nixpkgs.nixlore.dev> <267017.patch.d2c3b7799abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267017#discussion_r1390499192
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -337,6 +338,7 @@ mkDerivation (finalAttrs: {
>    ++ lib.optional withTreeSitter "--with-tree-sitter"
>    ++ lib.optional withXinput2 "--with-xinput2"
>    ++ lib.optional withXwidgets "--with-xwidgets"
> +  ++ lib.optional (withSmallJaDic && lib.versionAtLeast version "29") "--with-small-ja-dic"

I think it's better to remove `lib.versionAtLeast version "29"` from here and just blindly apply what was passed instead.
