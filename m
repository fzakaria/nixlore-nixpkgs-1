From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] postgresql: more cleanup
Date: Sun, 17 Mar 2024 14:30:37 +0000
Message-ID: <293996.rc1527525189@nixpkgs.nixlore.dev>
In-Reply-To: <293996.patch.67510f6baacd@nixpkgs.nixlore.dev>
References: <293996@nixpkgs.nixlore.dev> <293996.patch.67510f6baacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293996#discussion_r1527525189
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -9,111 +10,117 @@ let
> [...]
> +      replicationConn = "postgresql://${replicationUser}@localhost";
> +      baseBackupDir = "/tmp/pg_basebackup";
> +      walBackupDir = "/tmp/pg_wal";
> +      atLeast12 = lib.versionAtLeast pkg.version "12.0";
> +
> +      recoveryFile = if atLeast12
> +          then pkgs.writeTextDir "recovery.signal" ""
> +          else pkgs.writeTextDir "recovery.conf" "restore_command = 'cp ${walBackupDir}/%f %p'";

nitpick, we no longer have PostgreSQL<12 in nixpkgs, so I think we can remove this branch
