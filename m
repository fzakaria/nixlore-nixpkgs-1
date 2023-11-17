From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withCompressInstall flag
Date: Fri, 17 Nov 2023 12:26:09 +0000
Message-ID: <267946.rc1397212146@nixpkgs.nixlore.dev>
In-Reply-To: <267946.rc1397042374@nixpkgs.nixlore.dev>
References: <267946@nixpkgs.nixlore.dev> <267946.rc1397042374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267946#discussion_r1397212146
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -339,6 +343,7 @@ mkDerivation (finalAttrs: {
>    ++ lib.optional withXinput2 "--with-xinput2"
>    ++ lib.optional withXwidgets "--with-xwidgets"
>    ++ lib.optional withSmallJaDic "--with-small-ja-dic"
> +  ++ lib.optional (!withCompressInstall) "--without-compress-install"

Indeed! Something like `lib.withFeature withCompressInstall "compress-install"` would read much better
