From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Sun, 16 Mar 2025 05:09:16 +0000
Message-ID: <374647.rc1997484594@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1997484594
X-GitHub-Login: thomaseizinger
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

This doesn't do anything, the GUI client doesn't have a switch to turn off telemetry. (Telemetry is always off for self-hosted instances)
