From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Sat, 14 Sep 2024 02:08:24 +0000
Message-ID: <341656.rc1759642175@nixpkgs.nixlore.dev>
In-Reply-To: <341656.patch.da006946a927@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev> <341656.patch.da006946a927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1759642175
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -136,288 +144,379 @@ let
> [...]
> +    ];
> +
> +  buildInputs =
> +    [
> +      gettext
> +      gnutls
> +      (lib.getDev harfbuzz)
> +      jansson

`jansson` is not needed in Emacs 30.

https://github.com/emacs-mirror/emacs/blob/f3bb84e53b0cd24da9f7175f3d10b36ccf882849/etc/NEWS.30#L43
