From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 18:06:52 +0000
Message-ID: <353651.rc1850772774@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828347906@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828347906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850772774
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +        ];
> +        StateDirectory = "conduwuit";

> or to statically allocate the conduwuit user/group if they wish to put the unix socket in RuntimeDirectory.

This is how we recommend the usage of UNIX sockets in conduwuit, and technically the proper way to use them. The default `unix_socket_perms` config option in conduwuit is `660` and our example config documentation tells you to add the necessary `conduwuit` group to your reverse proxy.

https://conduwuit.puppyirl.gay/configuration/examples.html#example-configuration

```
# Uncomment unix_socket_path to listen on a UNIX socket at the specified
# path. If listening on a UNIX socket, you MUST remove/comment the
# 'address' key if definedm AND add your reverse proxy to the 'conduwuit'
# group, unless world RW permissions are specified with unix_socket_perms
# (666 minimum).
#
# example: "/run/conduwuit/conduwuit.sock"
#
#unix_socket_path =

# The default permissions (in octal) to create the UNIX socket with.
#
#unix_socket_perms = 660
```

Our example systemd unit also has this set: https://conduwuit.puppyirl.gay/configuration/examples.html#debian-systemd-unit-file

If users choose to use UNIX sockets differently, they're welcome to, but the more secure and proper way to use them is confining them.

I don't think the module should deviate from conduwuit's default and recommendations here.
