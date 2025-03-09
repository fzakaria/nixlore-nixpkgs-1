From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 12:46:14 +0000
Message-ID: <386878.rc1986314114@nixpkgs.nixlore.dev>
In-Reply-To: <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986314114
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,261 @@
> [...]
> +      restartIfChanged = false; # do not restart on "nixos-rebuild switch". It would seal the storage and disrupt the clients.
> +
> +      startLimitIntervalSec = 60;
> +      startLimitBurst = 3;
> +      serviceConfig = {
> +        User = "openbao";
> +        Group = "openbao";
> +        ExecStart = "${cfg.package}/bin/bao server ${configOptions}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} server ${configOptions}";
```
