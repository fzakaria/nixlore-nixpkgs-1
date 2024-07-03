From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Wed, 03 Jul 2024 15:04:13 +0000
Message-ID: <299841.rc1664351806@nixpkgs.nixlore.dev>
In-Reply-To: <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1664351806
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -41,60 +37,54 @@ in
> [...]
>          wantedBy = [ "sockets.target" ];
>        };
>      };
>  
> -    environment.systemPackages = [ cfg.package ];
> -    environment.pathsToLink = [ "/share/openxr" ];
> +    services = {
> +      monado.environment = {

Might it make sense to make `services.monado.environment` part of `options` so that `XRT_COMPOSITOR_LOG`, `XRT_PRINT_OPTIONS`, and `IPC_EXIT_ON_DISCONNECT` can be documented?
