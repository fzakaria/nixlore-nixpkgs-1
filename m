From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Mon, 30 Sep 2024 21:56:53 +0000
Message-ID: <345265.rc1781818700@nixpkgs.nixlore.dev>
In-Reply-To: <345265.r2338675417@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.r2338675417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781818700
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
> @@ -182,8 +185,10 @@ stdenv.mkDerivation rec {
> [...]
>    dontConfigure = true;
>  
> -  unpackPhase = ''
> +  unpackPhase = if ! apple-emoji then ''
>      rsync -a --chmod=+w $src/ .
> +  '' else ''
> +    dpkg-deb -x $src .
>    '';

Not a huge fan of the inconsistency here; would it be possible to keep the `dpkg-deb` in the `src` derivation regardless of the flag?
