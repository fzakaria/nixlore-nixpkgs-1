From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 13:25:23 +0000
Message-ID: <289593.rc1494546386@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1494546386
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -88,7 +103,7 @@ import ./make-test-python.nix {
>          config.confinement.packages = lib.singleton symlink;
>          testScript = ''
>            with subtest("check if symlinks are properly bind-mounted"):
> -              machine.fail("chroot-exec test -e /etc")
> +              machine.succeed("chroot-exec rmdir /etc")

:+1: This actually is better than before, since `machine.fail` could fail on unrelated things.
