From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.autorandr: remove `with lib;`
Date: Wed, 28 Aug 2024 20:45:21 +0000
Message-ID: <338018.rc1735270397@nixpkgs.nixlore.dev>
In-Reply-To: <338018.patch.fd12a262713f@nixpkgs.nixlore.dev>
References: <338018@nixpkgs.nixlore.dev> <338018.patch.fd12a262713f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338018#discussion_r1735270397
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -199,37 +196,37 @@ let
> [...]
>  
>    hookToFile = folder: name: hook:
> -    nameValuePair "xdg/autorandr/${folder}/${name}" {
> +    lib.nameValuePair "xdg/autorandr/${folder}/${name}" {
>        source = "${pkgs.writeShellScriptBin "hook" hook}/bin/hook";
>      };
>    profileToFiles = name: profile:
>      with profile;

careful, you won't get notifications for breakage under this `with`
