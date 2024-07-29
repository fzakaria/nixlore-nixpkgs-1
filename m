From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 3.3.0 -> 3.3.2
Date: Mon, 29 Jul 2024 13:59:14 +0000
Message-ID: <326698.rc1695293792@nixpkgs.nixlore.dev>
In-Reply-To: <326698.patch.4ec6a07ad35b@nixpkgs.nixlore.dev>
References: <326698@nixpkgs.nixlore.dev> <326698.patch.4ec6a07ad35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326698#discussion_r1695293792
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -28,44 +28,31 @@
> [...]
> -
>    postPatch = ''
>      patchShebangs build-aux/cargo.sh
> +    meson rewrite kwargs set project / version '${finalAttrs.version}'
>    '';
>  
> -  strictDeps = true;
> +  # strictDeps = true;

Did you comment this out for testing? It looks like this still builds with it re-enabled.
