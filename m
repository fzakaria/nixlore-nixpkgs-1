From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 18 Feb 2024 15:34:59 +0000
Message-ID: <289593.rc1493790686@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493790686
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -48,16 +48,22 @@ import ./make-test-python.nix {
>        { config.confinement.mode = "chroot-only";
>          testScript = ''
>            with subtest("chroot-only confinement"):
> -              paths = machine.succeed('chroot-exec ls -1 / | paste -sd,').strip()
> -              assert_eq(paths, "bin,nix,run")
> +              paths = machine.succeed('chroot-exec ls -Am /').strip()
> +              assert_eq(paths, "bin, dev, etc, nix, proc, root, run, sys, usr, var")

This actually should *not* be like this. In `chroot-only` confinement, there should **only** be `/bin` and `/nix` and even `/run` is **not** expected to be there since it should be the *most* restricted environment. Having all that stuff in there means there is certainly something wrong (and already in the first place, since `/run` is in there, which was introduced via 64556974b6674338a227d559975c9b4710f6e751, maybe @Mic92 can explain why).
