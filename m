From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Sun, 16 Mar 2025 08:51:29 +0000
Message-ID: <374647.rc1997532159@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1997484594@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1997484594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1997532159
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/gui-client.nix b/nixos/modules/services/networking/firezone/gui-client.nix
> @@ -0,0 +1,141 @@
> [...]
> +        fi
> +
> +        exec ${getExe' cfg.package "firezone-client-ipc"} run
> +      '';
> +
> +      environment = {
> +        FIREZONE_NAME = cfg.name;
> +        FIREZONE_NO_TELEMETRY = boolToString (!cfg.enableTelemetry);

Oh good point, I probably copy pasted this from the headless client
