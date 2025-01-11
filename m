From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Sat, 11 Jan 2025 14:35:21 +0000
Message-ID: <367972.rc1912060003@nixpkgs.nixlore.dev>
In-Reply-To: <367972.rc1901318924@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.rc1901318924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1912060003
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    kdePackages.qtsvg
> +    kdePackages.qt5compat
> +  ];
> +
> +  qtWrapperArgs = [
> +    ''--prefix PATH : ${
> +      lib.makeBinPath [
> +        busybox

Might make sense to use `procps` and `iproute2` instead. Not sure, didn't test
