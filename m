From: "fairct" <fairct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.r8168: 8.052.01 -> 8.053.00, remove broken
Date: Mon, 13 May 2024 11:45:23 +0000
Message-ID: <311238.rc1598335967@nixpkgs.nixlore.dev>
In-Reply-To: <311238.rc1598135203@nixpkgs.nixlore.dev>
References: <311238@nixpkgs.nixlore.dev> <311238.rc1598135203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311238#discussion_r1598335967
X-GitHub-Login: fairct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
> @@ -53,7 +53,7 @@ in stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ timokau ];
> -    broken = (lib.versions.majorMinor kernel.modDirVersion) != "5.15";
> +    maintainers = with maintainers; [];
> +    broken = (lib.versions.majorMinor kernel.modDirVersion) > "6.8";

can do - saw a reference to this syntax on an old PR but couldn't find a modern example - wasn't sure if the syntax was still valid
