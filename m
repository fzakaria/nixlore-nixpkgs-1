From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 13:33:12 +0000
Message-ID: <289593.rc1494556019@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.f7d026b4312a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1494556019
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -80,6 +86,15 @@ import ./make-test-python.nix {
>                machine.fail("chroot-exec touch /bin/test")
>          '';
>        }
> +      { config.serviceConfig.DynamicUser = true;

I'd also do this same test for the `full-apivfs` and `chroot-only` modes, since we really want to make sure that `DynamicUser` behaves the same. One difference when using `chroot-only` is for example that there is a `/var/tmp` directory (which is *writable*) when using `DynamicUser`.
