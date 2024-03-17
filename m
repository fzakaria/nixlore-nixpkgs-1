From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-kde: 0.2.4 -> 0.2.6
Date: Sun, 17 Mar 2024 15:35:04 +0000
Message-ID: <296564.rc1527536975@nixpkgs.nixlore.dev>
In-Reply-To: <296564.rc1527530525@nixpkgs.nixlore.dev>
References: <296564@nixpkgs.nixlore.dev> <296564.rc1527530525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296564#discussion_r1527536975
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -1,62 +1,89 @@
> [...]
> +lib.checkListOfEnum "Invalid window decoration style, valid styles are ${toString validWinDecStyles}" validWinDecStyles winDecStyles
>  
> -  installPhase = ''
> -    runHook preInstall
> -    patchShebangs .
> +stdenvNoCC.mkDerivation
> +  rec {
> +    pname = "kde";

I was also considering this. I'll have a look at how #294507 handled the script and work on a version with the "master" catppuccin theme. If anyone has any input on a potential preferred method, I think it would be a helpful discussion
