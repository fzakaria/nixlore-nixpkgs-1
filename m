From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:13:54 +0000
Message-ID: <372979.rc1995859075@nixpkgs.nixlore.dev>
In-Reply-To: <372979.r2685983325@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.r2685983325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995859075
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -268,6 +268,7 @@ in
>          ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
>          ln -s "${systemd}/example/tmpfiles.d/var.conf"
>          ln -s "${systemd}/example/tmpfiles.d/x11.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/provision.conf"

https://github.com/systemd/systemd/blob/main/tmpfiles.d/provision.conf

> Provision additional login messages from credentials, if they are set. Note that these lines are NOPs if the credentials are not set or if the files already exist.
> Provision a /etc/hosts file from credentials.
> Provision SSH key for root

Of these three things this does, I expected one of them in this PR: the SSH keys for root. The `/etc/hosts` change was unexpected to me. cc @alyssais
