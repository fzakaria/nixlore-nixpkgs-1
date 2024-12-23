From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Mon, 23 Dec 2024 09:22:38 +0000
Message-ID: <367106.rc1895516919@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1894941891@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1894941891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1895516919
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -37,14 +46,30 @@ in
>        '';
>      };
>  
> -    # NOTE: We don't use top-level jupyter because we don't
> -    # want to pass in JUPYTER_PATH but use .environment instead,
> -    # saving a rebuild.
> -    package = lib.mkPackageOption pkgs [ "python3" "pkgs" "notebook" ] { };

added the option to overwrite the jupyter package
