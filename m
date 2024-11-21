From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 21 Nov 2024 12:29:09 +0000
Message-ID: <353651.rc1851969143@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1851969143
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +          global.unix_socket_path = lib.mkOption {
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            description = ''
> +              Listen on a UNIX socket at the specified path. If listening on a UNIX socket,
> +              listening on an address will be disabled. The `address` option must be set to
> +              `null` (the default value). You must add your reverse proxy to the `conduwuit`
> +              group, unless RW permissions are specified with `unix_socket_perms` (666 minimum).

```suggestion
              group.
              
              This will automatically disable the `DynamicUser` systemd feature and add a static user/group
              to your system since this is the intended way how unix sockets should be used with conduwuit.
```
