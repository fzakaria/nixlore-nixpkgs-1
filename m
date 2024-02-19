From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Mon, 19 Feb 2024 00:31:55 +0000
Message-ID: <289701.rc1493890634@nixpkgs.nixlore.dev>
In-Reply-To: <289701.rc1493860268@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.rc1493860268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1493890634
X-GitHub-Login: kylechui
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

I thought that it would make more sense to split the installation of the `logid` binary from the installation of the `systemd` service, to let the user have more flexibility. Additionally, defining the `systemd` service separately would allow us to configure it with more hardened security privileges I believe(?)
