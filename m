From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Fri, 18 Oct 2024 22:29:54 +0000
Message-ID: <348701.rc1807068325@nixpkgs.nixlore.dev>
In-Reply-To: <348701.rc1806588467@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev> <348701.rc1806588467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701#discussion_r1807068325
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -539,204 +789,306 @@ in
> [...]
> +                # don't detach into a daemon process
> +                + "-f /etc/ssh/sshd_config";
> +              KillMode = "process";
> +              LockPersonality = true;
> +              RestrictAddressFamilies = [
> +                "~AF_NETLINK"
> +                "~AF_PACKET"
> +              ];

Again, this is a *draft* PR. Please leave feedback until it's ready to be reviewed, or until asked to review it. `RestrictAddressFamilies` is still in the to do list.
