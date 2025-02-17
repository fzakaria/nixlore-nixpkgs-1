From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 20:16:51 +0000
Message-ID: <374647.rc1958740684@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958738021@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958738021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958740684
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/gui-client.nix b/nixos/modules/services/networking/firezone/gui-client.nix
> @@ -0,0 +1,142 @@
> [...]
> +          if [[ ! -e client_id ]]; then
> +            uuidgen -r > client_id
> +          fi
> +          export FIREZONE_ID=$(< client_id)
> +        fi
> +
> +        # run-debug logs to stdout instead of file, which is preferrable
> +        exec ${getExe' cfg.package "firezone-client-ipc"} run-debug

The "Export Logs" functionality of the client will be broken if you don't log to files.

Patching the function here wouldn't be too difficult to include stdout logging: https://github.com/firezone/firezone/blob/2d70a8ed31ef0718b65a79eed4cb7a5badeea455/rust/headless-client/src/ipc_service.rs#L661
