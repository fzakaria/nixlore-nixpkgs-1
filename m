From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 20:12:41 +0000
Message-ID: <374647.rc1958738021@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958738021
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

```suggestion
        exec ${getExe' cfg.package "firezone-client-ipc"} run
```

The `run-debug` command is only meant for debugging. Please don't rely on it for production. We can promise any stability around it whatsoever.
