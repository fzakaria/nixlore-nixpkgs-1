From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Fri, 18 Oct 2024 22:27:23 +0000
Message-ID: <348701.rc1807067255@nixpkgs.nixlore.dev>
In-Reply-To: <348701.rc1806586293@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev> <348701.rc1806586293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701#discussion_r1807067255
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -539,204 +789,306 @@ in
> [...]
> +                + "-f /etc/ssh/sshd_config";
> +              KillMode = "process";
> +              LockPersonality = true;
> +              RestrictAddressFamilies = [
> +                "~AF_NETLINK"
> +                "~AF_PACKET"
> +              ];
> +              RestrictNamespaces = [

1. Because I'm following the recommendations of `systemd-analyze security sshd`.
2. Because this might break something. If it does break something, reverting a single line commit is going to be miles easier than figuring out what all the namespaces are, and then excluding one of them.
