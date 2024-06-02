From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Sun, 02 Jun 2024 15:34:49 +0000
Message-ID: <306615.rc1623487236@nixpkgs.nixlore.dev>
In-Reply-To: <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1623487236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/filebrowser.nix b/nixos/modules/services/misc/filebrowser.nix
> @@ -0,0 +1,152 @@
> [...]
> +          ${cmd} config set --port=${
> +            builtins.toString cfg.settings.port
> +          } || exit $?
> +
> +          exec ${cmd}
> +        '';
> +      };
> +

```suggestion
      };
      script = ''
        ${preamble}

        ${cmd} config set --address=${cfg.settings.address} || exit $?
        ${cmd} config set --port=${toString cfg.settings.port} || exit $?

        exec ${cmd}
      '';
```
we don't need the extra wrapper here
