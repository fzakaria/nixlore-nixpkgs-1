From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Thu, 11 Jul 2024 12:13:48 +0000
Message-ID: <318599.rc1673909497@nixpkgs.nixlore.dev>
In-Reply-To: <318599.rc1673885083@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev> <318599.rc1673885083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#discussion_r1673909497
X-GitHub-Login: pacien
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

Good catch!
While fixing the options, I copied the mistake from the previous documentation…
Here are two possible solutions (pick one):
- https://github.com/NixOS/nixpkgs/pull/326298
- https://github.com/NixOS/nixpkgs/pull/326315
