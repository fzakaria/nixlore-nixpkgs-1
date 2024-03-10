From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap{,-splitter}: make deterministic add missing phase hook calls
Date: Sun, 10 Mar 2024 16:49:29 +0000
Message-ID: <294708.rc1518895599@nixpkgs.nixlore.dev>
In-Reply-To: <294708.rc1518893181@nixpkgs.nixlore.dev>
References: <294708@nixpkgs.nixlore.dev> <294708.rc1518893181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294708#discussion_r1518895599
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -53,36 +63,50 @@ stdenv.mkDerivation rec {
> [...]
> +    homepage = "https://www.mkgmap.org.uk/";
>      license = licenses.gpl2Only;
> +    mainProgram = "mkgmap";
>      maintainers = with maintainers; [ sikmir ];
>      platforms = platforms.all;
> -    mainProgram = "mkgmap";
>    };
> +  sourceProvenance = with sourceTypes; [

Ah, sorry about that, it's fixed now
