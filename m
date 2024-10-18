From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Fri, 18 Oct 2024 14:22:20 +0000
Message-ID: <348701.rc1806588467@nixpkgs.nixlore.dev>
In-Reply-To: <348701.patch.f97659b58dd6@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev> <348701.patch.f97659b58dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701#discussion_r1806588467
X-GitHub-Login: SuperSandro2000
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

I don't think sshd needs anything besides AF_UNIX, AF_INET and AF_INET6
