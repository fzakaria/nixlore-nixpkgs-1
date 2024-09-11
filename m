From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: accept lists
Date: Wed, 11 Sep 2024 20:50:40 +0000
Message-ID: <341244.rc1755588097@nixpkgs.nixlore.dev>
In-Reply-To: <341244.patch.4c8a43881f3c@nixpkgs.nixlore.dev>
References: <341244@nixpkgs.nixlore.dev> <341244.patch.4c8a43881f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341244#discussion_r1755588097
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -5,7 +5,9 @@ with lib;
>  let
>    cfg = config.services.samba;
>  
> -  settingsFormat = pkgs.formats.ini { };
> +  settingsFormat = pkgs.formats.ini {
> +    listToValue = lib.concatMapStringsSep " " (generators.mkValueStringDefault { });

This could be
```suggestion
    listToValue = lib.concatStringsSep " ";
```
using https://github.com/NixOS/nixpkgs/pull/341248
