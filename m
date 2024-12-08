From: "Birdy2014" <Birdy2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ebusd: fix device access
Date: Sun, 08 Dec 2024 20:42:44 +0000
Message-ID: <352743.rc1875040082@nixpkgs.nixlore.dev>
In-Reply-To: <352743.rc1872964559@nixpkgs.nixlore.dev>
References: <352743@nixpkgs.nixlore.dev> <352743.rc1872964559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352743#discussion_r1875040082
X-GitHub-Login: Birdy2014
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

Oh, I missed that. I made some changes and it also works now with ens:DEVICE and enh:DEVICE.
