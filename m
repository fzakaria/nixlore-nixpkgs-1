From: "knvpk" <knvpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.harlequin-mysql: init at 0.3.0
Date: Sat, 25 Jan 2025 06:51:16 +0000
Message-ID: <353633.rc1929489153@nixpkgs.nixlore.dev>
In-Reply-To: <353633.rc1846192364@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev> <353633.rc1846192364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633#discussion_r1929489153
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # To prevent circular dependency
> +  # as harlequin-mysql requires harlequin which requires harlequin-mysql
> +  doCheck = false;
> +  pythonRemoveDeps = [
> +    "harlequin"
> +  ];
> +

Hi Seems no other deps other tha harlequin is required for this package, This file also didnt mentioned anything https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/harlequin-postgres/default.nix#L37
