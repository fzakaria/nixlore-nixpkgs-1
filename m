From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: init at 0.5.0-rc.5; nixos/matrix-continuwuity: init
Date: Mon, 05 May 2025 07:16:57 +0000
Message-ID: <400637.rc2072947809@nixpkgs.nixlore.dev>
In-Reply-To: <400637.patch.c878ad10fbe9@nixpkgs.nixlore.dev>
References: <400637@nixpkgs.nixlore.dev> <400637.patch.c878ad10fbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400637#discussion_r2072947809
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
> @@ -0,0 +1,265 @@
> [...]
> +        NoNewPrivileges = true;
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;

https://linux-audit.com/systemd/settings/units/protectproc/
https://linux-audit.com/systemd/settings/units/protectsystem/

I think `ProtectSystem` additionally needs `ReadWritePaths = [ ... ];` to be added. It might be enough to add the runtime path and database path. I'm not sure though.

```suggestion
        ProtectKernelTunables = true;
        ProtectProc = "invisible";
        ProtectSystem = "strict";
```
