From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Tue, 07 Jan 2025 23:02:25 +0000
Message-ID: <279676.rc1906138385@nixpkgs.nixlore.dev>
In-Reply-To: <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1906138385
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
> @@ -28,6 +33,11 @@ stdenv.mkDerivation {
>    patches = [ ./path.patch ];
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  postPatch = ''
> +    export coreutils='${coreutils}'
> +    substituteAllInPlace ./rcmain.unix
> +  '';
> +

I was more thinking about something like this: https://github.com/NixOS/nixpkgs/blob/0400660b4175eb44b01dd29d5022ca7a6128269b/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix#L33-L38
