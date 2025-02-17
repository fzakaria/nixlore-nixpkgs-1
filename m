From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:22:00 +0000
Message-ID: <374647.rc1958819679@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958738021@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958738021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958819679
X-GitHub-Login: oddlama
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

Ah that's too bad. I opted for run-debug specifically because it doesn't log to a file. Since this is a root service, we explicitly want it to log to the system journal via stdout/err to have all service logs centralized. I didn't see an option to do this without run-debug.
