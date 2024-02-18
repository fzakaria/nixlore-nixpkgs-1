From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 18 Feb 2024 15:38:31 +0000
Message-ID: <289593.rc1493791257@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493791257
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -48,16 +48,22 @@ import ./make-test-python.nix {
> [...]
>                machine.succeed("chroot-exec chown 65534 /bin")
>          '';
>        }
>        { testScript = ''
>            with subtest("full confinement with APIVFS"):
> -              machine.fail("chroot-exec ls -l /etc")
> +              paths = machine.succeed('chroot-exec ls -Am /etc').strip()
> +              assert_eq(paths, "")

Again, even with APIVFS, `/etc` should *not* be there if you don't *explicitly* specify it, eg. via `BindPaths` or `BindReadOnlyPaths`.
