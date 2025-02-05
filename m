From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:06:25 +0000
Message-ID: <379688.rc1943597831@nixpkgs.nixlore.dev>
In-Reply-To: <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev> <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943597831
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -94,7 +109,7 @@ let
>                serviceConfig = {
>                  User = "cfssl";
>                  Type = "oneshot";
> -                WorkingDirectory = config.services.cfssl.dataDir;
> +                inherit (config.systemd.services.cfssl.serviceConfig) WorkingDirectory StateDirectory StateDirectoryMode;

`cfssl`'s home directory was being created by systemd via `StateDirectory`. Since `cfssl-init` runs before `cfssl`, the directory hasn't been created yet so we inherit the values so it should do the same thing.
