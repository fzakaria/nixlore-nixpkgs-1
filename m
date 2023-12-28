From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 20:08:56 +0000
Message-ID: <276997.rc1437861954@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1437861954
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -21,28 +22,27 @@ stdenv.mkDerivation rec {
> [...]
>    '';
> 
>    meta = with lib; {
>      homepage = "https://www.maltego.com";
>      description = "An open source intelligence and forensics application, enabling to easily gather information about DNS, domains, IP addresses, websites, persons, and so on";
>      maintainers = with maintainers; [ d3vil0p3r ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

Small observation, I'd rather leave this as `platforms.linux ++ platforms.darwin`. I am not sure what systems are covered with `all`, so I'd rather reduce the scope to keep it easier when maintaining.
