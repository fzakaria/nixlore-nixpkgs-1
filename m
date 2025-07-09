From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 02:46:32 +0000
Message-ID: <423642.rc2193893519@nixpkgs.nixlore.dev>
In-Reply-To: <423642.patch.a8fc3bbe4d47@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.patch.a8fc3bbe4d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2193893519
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,71 @@
> [...]
> +        setuid = false;
> +        setgid = false;
> +        source = "${run0-wrapper}/bin/run0";
> +    };
> +
> +
> +
> +    security.pam.services.run0 = cfg.pamCfg;

Upstream uses `systemd-run0` instead of just `run0`: https://github.com/systemd/systemd/blob/main/src/run/systemd-run0.in

```suggestion
    security.pam.services.systemd-run0 = cfg.pamCfg;
```
