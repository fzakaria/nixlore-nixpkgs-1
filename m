From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Thu, 11 Jul 2024 11:54:44 +0000
Message-ID: <318599.rc1673885083@nixpkgs.nixlore.dev>
In-Reply-To: <318599.patch.51b246a1acd4@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev> <318599.patch.51b246a1acd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#discussion_r1673885083
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
> @@ -3,70 +3,128 @@
> [...]
> -      user = mkOption {
> +      socket.user = mkOption {
>          type = types.nullOr types.str;
>          default = null;
> -        description = "User permissions for the socket.";
> +        description = ''
> +          User to be set as owner of the UNIX socket.
> +          Defaults to the process running user.

This is not true (also in the case of true). If unset, it defaults to the empty string in the systemd configuration which results in the socket being owned by `root`.
