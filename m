From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd-dispatcher: use writeShellScript to ease use
Date: Tue, 08 Apr 2025 22:48:23 +0000
Message-ID: <370347.rc2034134425@nixpkgs.nixlore.dev>
In-Reply-To: <370347.patch.7a564cf0cd0e@nixpkgs.nixlore.dev>
References: <370347@nixpkgs.nixlore.dev> <370347.patch.7a564cf0cd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370347#discussion_r2034134425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -103,21 +103,26 @@ in
> [...]
> -                destination = "/${state}.d/${name}";
> -                executable = true;
> -              }
> -            ) cfg.onState)
> -          ) cfg.rules;
> -        };
> +        scriptDir =
> +          pkgs.runCommand "networkd-dispatcher-script-dir" { } ''

```suggestion
          pkgs.runCommand "networkd-dispatcher-script-dir" { } (''
```
