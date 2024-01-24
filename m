From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Wed, 24 Jan 2024 07:30:26 +0000
Message-ID: <279769.rc1464440135@nixpkgs.nixlore.dev>
In-Reply-To: <279769.rc1453689484@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.rc1453689484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1464440135
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -588,6 +588,9 @@ with pkgs;
>  
>    crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
>  
> +  inherit (callPackage ../misc/crust { })
> +    crustFirmwareOrangePi3LTS;
> +

I tried to put it under pkgs/by-name before, but the CI "Check pkgs/by-name" failed. Probably because this pr uses inherit derivation?
