From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qMasterPassword: 1.2.4 -> 2.0
Date: Thu, 07 Dec 2023 03:40:37 +0000
Message-ID: <271652.rc1418271901@nixpkgs.nixlore.dev>
In-Reply-To: <271652.patch.71ae5a5023ed@nixpkgs.nixlore.dev>
References: <271652@nixpkgs.nixlore.dev> <271652.patch.71ae5a5023ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271652#discussion_r1418271901
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40950,7 +40950,12 @@ with pkgs;
> [...]
>  
> -  qMasterPassword = libsForQt5.callPackage ../applications/misc/qMasterPassword { };
> +  qMasterPassword = qt6Packages.callPackage ../applications/misc/qMasterPassword { };
> +
> +  qMasterPassword-wayland = qt6Packages.callPackage ../applications/misc/qMasterPassword {
> +    x11Support = false;
> +    waylandSupport = true;
> +  };

Please split this into a separate commit: `qMasterPassword-wayland: init at ...`
