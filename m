From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Tue, 04 Mar 2025 11:42:38 +0000
Message-ID: <370003.rc1979262937@nixpkgs.nixlore.dev>
In-Reply-To: <370003.patch.e0ac5194ab67@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev> <370003.patch.e0ac5194ab67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#discussion_r1979262937
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
> @@ -53,7 +53,7 @@ import ./make-test-python.nix (
>          machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"nullvalue\";' | osqueryi | tee /dev/console | grep -q ${nullvalue}")
>  
>          # Module creates directories for default database_path and pidfile flag values.
> -        machine.succeed("test -d $(dirname ${cfg.flags.database_path})")
> +        machine.succeed("test -d $(dirname /var/lib/${cfg.flags.database_path})")

This change needs be reverted, the `default cfg.flags.database_path` is now correct.
