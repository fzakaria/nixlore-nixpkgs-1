From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Sun, 22 Dec 2024 13:57:16 +0000
Message-ID: <367106.rc1894941891@nixpkgs.nixlore.dev>
In-Reply-To: <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1894941891
X-GitHub-Login: JohnRTitor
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

Restore the package option, but change it to jupyter. This allows overriding the package when needed.
