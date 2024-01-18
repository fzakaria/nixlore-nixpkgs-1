From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Thu, 18 Jan 2024 22:34:05 +0000
Message-ID: <270727.rc1458046188@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.eec184574429@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.eec184574429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1458046188
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-sysusers-mutable.nix b/nixos/tests/systemd-sysusers-mutable.nix
> @@ -0,0 +1,71 @@
> [...]
> +    boot.initrd.systemd.enable = true;
> +    boot.kernelPackages = pkgs.linuxPackages_latest;
> +
> +    # Override the empty root password set by the test instrumentation
> +    users.users.root.hashedPasswordFile = lib.mkForce null;
> +    users.users.root.initialHashedPassword = rootPassword;
> +    users.users.normalo = {
> +      isNormalUser = true;

maybe this was anyway mentioned but what about [this](https://manpages.ubuntu.com/manpages/bionic/man5/sysusers.d.5.html)?

> systemd-sysusers uses the files from sysusers.d directory to create system users and
       groups at package installation or boot time. This tool may be used to allocate system
       users and groups only, it is not useful for creating non-system (i.e. regular, "human")
       users and groups, as it accesses [/etc/passwd](file:///etc/passwd) and [/etc/group](file:///etc/group) directly, bypassing any more
       complex user databases, for example any database involving NIS or LDAP.
