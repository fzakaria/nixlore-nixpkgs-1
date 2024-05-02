From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 02 May 2024 16:42:37 +0000
Message-ID: <286140.rc1587958471@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1541151630@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1541151630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1587958471
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1378,6 +1403,10 @@ in
>            assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
>            message = "Invalid value given to the networking.hostId option.";
>          }
> +        {
> +          assertion = cfg.machineId == null || (stringLength cfg.machineId == 32 && isHexString cfg.machineId);
> +          message = "Invalid value given to the networking.machineId option.";

I'm keeping the example, but making an assertion to ensure it isn't just copy-pasted.
