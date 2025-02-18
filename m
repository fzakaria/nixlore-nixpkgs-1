From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 00:56:00 +0000
Message-ID: <374647.rc1958899851@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958738021@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958738021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958899851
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

I agree it would be better if we'd log to stdout for systemd services. Unfortunately, we haven't had the bandwidth yet to implement this. The same codebase is used on Windows as well and we didn't want to have too many diverging codepaths.

The easiest way to achieve this would be to patch the above function to _also_ log to stdout in addition to the files. Then you don't have to rely on `run-debug` which I'd really ask you not to.

I think the ideal solution would be to only log to stdout for systemd services and adapt our "export logs" functionality to use journalctl on Linux.

Unfortunately, Windows sends stdout to /dev/null for Windows Services so we'd always have to log to a file there I think. Open to other solutions as well if anybody knows Windows well.
