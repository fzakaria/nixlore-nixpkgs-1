From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withSmallJaDic flag
Date: Mon, 13 Nov 2023 06:43:32 +0000
Message-ID: <267017.rc1390673038@nixpkgs.nixlore.dev>
In-Reply-To: <267017.rc1390499192@nixpkgs.nixlore.dev>
References: <267017@nixpkgs.nixlore.dev> <267017.rc1390499192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267017#discussion_r1390673038
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -337,6 +338,7 @@ mkDerivation (finalAttrs: {
>    ++ lib.optional withTreeSitter "--with-tree-sitter"
>    ++ lib.optional withXinput2 "--with-xinput2"
>    ++ lib.optional withXwidgets "--with-xwidgets"
> +  ++ lib.optional (withSmallJaDic && lib.versionAtLeast version "29") "--with-small-ja-dic"

I was wondering whether there'd be any `configure` errors otherwise, but now i see that things like `--with-tree-sitter` are also present here (and it seems like Emacs just emits a warning if a `--with-*`-style `configure` option is not found)
