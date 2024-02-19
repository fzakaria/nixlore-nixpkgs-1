From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Mon, 19 Feb 2024 00:34:36 +0000
Message-ID: <289701.rc1493891303@nixpkgs.nixlore.dev>
In-Reply-To: <289701.rc1493860268@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.rc1493860268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1493891303
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/logiops/default.nix b/pkgs/misc/drivers/logiops/default.nix
> @@ -1,20 +1,30 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-1v728hbIM2ODtB+r6SYzItczRJCsbuTvhYD2OUM1+/E=";
> +    sha256 = "sha256-9nFTud5szQN8jpG0e/Bkp+I9ELldfo66SdfVCUTuekg=";
> +    fetchSubmodules = true;
>    };
>  
> -  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> -

Yes, but it is already split by `environment.systemPackages` not implying `systemd.packages`, so the unit in the package will not be defined for your NixOS module. It's nice to ship what upstream ships in our package, if someone wants it. And more importantly: `patches` are fragile.
