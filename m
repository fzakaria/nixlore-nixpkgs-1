From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Fri, 23 Feb 2024 22:55:34 +0000
Message-ID: <289593.rc1501249558@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1500189510@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1500189510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1501249558
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -80,6 +86,77 @@ import ./make-test-python.nix {
> [...]
> +          /run
> +          /run/systemd
> +          /run/systemd/incoming
> +          /sys
> +          /tmp
> +          /usr
> +          /var
> +          /var/tmp

> Should I add an option to control that?

Hm, difficult to say since then explicitly providing `PrivateTmp` would then result in a no-op. On the other hand when using `systemd-confinement` with `chroot-only` mode, I pretty much expect that there is not a single directory that is writable. For example I usually start with `{ binSh = null; mode = "chroot-only"; }` as the most restrictive environment and then only lift those restrictions when absolutely necessary.

Having a single writable directory there would already implicitly lift those restrictions and the documentation you linked about why `PrivateTmp` are forced-on by default only make sense if you assume that `/tmp` and `/var/tmp` are *already there* which in this case they are not.

Adding stuff to `InaccessiblePaths` also makes it confusing, since we deviate from the systemd documentation. Additionally, "emulating" `PrivateTmp` on our side would introduce unnecessary complexity.

So maybe we should instead document on our side that if you want the *most* restrictive environment (from a filesystem perspective) possible, you have to use dedicated users.

> Should I add an option to control that?

Good question... I usually try to only introduce options whenever really necessary and in this case people can just add `InaccessiblePaths`, but given that this makes it even more verbose to start with the most restrictive configuration, a shortcut could make sense. Additionally, having such a shortcut would also mean that we can explicitly test this scenario.

Better ideas? Also, cc @martinetd on this.
