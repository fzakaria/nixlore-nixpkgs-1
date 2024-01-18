From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Thu, 18 Jan 2024 22:42:37 +0000
Message-ID: <270727.rc1458052771@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1458046188@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1458046188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1458052771
X-GitHub-Login: nikstur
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

Do you mean their differentiation between system users and normal users? In the systemd universe "normal" users are only those managed by homed. "system" users are those that get an entry in /etc/passwd and friends. So I'd say NixOS only ever had "system" users from the systemd perspective.
