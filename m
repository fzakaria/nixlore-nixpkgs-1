From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: bcachefs decryption
Date: Mon, 23 Oct 2023 06:17:47 +0000
Message-ID: <262854.rc1368173041@nixpkgs.nixlore.dev>
In-Reply-To: <262854.patch.0425c4de6d1e@nixpkgs.nixlore.dev>
References: <262854@nixpkgs.nixlore.dev> <262854.patch.0425c4de6d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262854#discussion_r1368173041
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -34,17 +34,43 @@ let
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecCondition = "${pkgs.bcachefs-tools}/bin/bcachefs unlock -c \"${device}\"";
> +        Restart = "on-failure";
> +        RestartMode = "direct";
> +        # Ideally, this service would lock the key on stop.
> +        # As is, RemainAfterExit doesn't accomplish anything.
> +        RemainAfterExit = true;

```suggestion
        RemainAfterExit = true;
        KeyringMode = "inherit";
```
Does this improve the workyness of your manual experimentation?
