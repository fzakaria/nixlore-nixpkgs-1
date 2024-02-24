From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sat, 24 Feb 2024 21:37:27 +0000
Message-ID: <289593.rc1501701403@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1500189510@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1500189510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1501701403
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

Okay, thought (and rubberduckied) about this some more:

Maybe we should keep the assertion about `DynamicUser`, but instead of directing people to create a dedicated user account, we instead point towards a new `confinement.dynamicUser` option, which should be used.

The assertion as well as the option should then explicitly state that whenever one is using `confinement.dynamicUser`, the behaviour is different from what is documented by systemd in that `PrivateTmp` defaults to `false` (internally via the `InaccessiblePaths` workaround mentioned earlier) and needs to be explicitly set to `true`.

What do you think?
