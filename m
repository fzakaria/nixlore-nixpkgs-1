From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: drop wanted by if socket does not exist
Date: Fri, 16 May 2025 19:36:24 +0000
Message-ID: <407696.rc2093583610@nixpkgs.nixlore.dev>
In-Reply-To: <407696.patch.b3fb0b249a96@nixpkgs.nixlore.dev>
References: <407696@nixpkgs.nixlore.dev> <407696.patch.b3fb0b249a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407696#discussion_r2093583610
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -127,13 +127,13 @@ in
>          "systemd-journal-catalog-update.service"
>          "systemd-journald-sync@.service"
>        ]
> -      ++ (lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket")
> +      ++ lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket"

I would prefer to just remove this check instead and include `systemd-journald-audit.socket` unconditionally

The unit has `ConditionSecurity=audit; ConditionSecurity=CAP_AUDIT_READ` so it will already automatically be skipped inside containers https://github.com/systemd/systemd/blob/7c087d802fa7ed68c7eb88b5b69bbdd6b93a86ae/units/systemd-journald-audit.socket#L15


and `wantedBy` is a soft dependency so there is no harm in always including it as far as I'm aware
