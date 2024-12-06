From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ebusd: fix device access
Date: Fri, 06 Dec 2024 09:56:59 +0000
Message-ID: <352743.rc1872964559@nixpkgs.nixlore.dev>
In-Reply-To: <352743.patch.0c1feac497d4@nixpkgs.nixlore.dev>
References: <352743@nixpkgs.nixlore.dev> <352743.patch.0c1feac497d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352743#discussion_r1872964559
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/ebusd.nix b/nixos/modules/services/home-automation/ebusd.nix
> @@ -169,7 +169,7 @@ in
>          LockPersonality = true;
>          MemoryDenyWriteExecute = false;
>          NoNewPrivileges = true;
> -        PrivateDevices = usesDev;
> +        PrivateDevices = !usesDev;

What if the device is ens:DEVICE or enh:DEVICE? Does that usage already work with PrivateDevices = true?
