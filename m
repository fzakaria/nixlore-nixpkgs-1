From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: kill sound.enable and friends with fire
Date: Mon, 15 Jul 2024 07:31:11 +0000
Message-ID: <326262.rc1677414068@nixpkgs.nixlore.dev>
In-Reply-To: <326262.patch.3eeff54780a1@nixpkgs.nixlore.dev>
References: <326262@nixpkgs.nixlore.dev> <326262.patch.3eeff54780a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326262#discussion_r1677414068
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -3,132 +3,38 @@
>  
>  with lib;
>  
> -let
> -
> -  inherit (pkgs) alsa-utils;

@K900 Speaking as one of the two people still running ALSA, setting `hardware.alsa.enablePersistence` to `true` gives me an `undefined variable 'alsa-utils'` error upon evaluation—I suppose because this line was removed? Or am I doing something wrong?

(EDIT: I should note that the error does not go away if I add `alsa-utils` to my `systemPackages`)
