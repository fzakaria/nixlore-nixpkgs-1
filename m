From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 14 Mar 2024 22:13:05 +0000
Message-ID: <286140.rc1525544727@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1525485453@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1525485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1525544727
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -521,7 +521,10 @@ in
>      };
>  
>      networking.hostId = mkOption {
> -      default = null;
> +      default = lib.optionalString (config.networking.machineId != null) lib.substring 0 8 config.networking.machineId;

You're right, it should be null or nonEmpty – I added a suggestion for the `type` to reflect that.
