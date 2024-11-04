From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Mon, 04 Nov 2024 20:31:15 +0000
Message-ID: <353651.rc1828342711@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1828342711
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +          global.trusted_servers = lib.mkOption {
> +            type = lib.types.listOf lib.types.str;
> +            default = [ "matrix.org" ];
> +            description = "Servers trusted with signing server keys.";
> +          };
> +          global.address = lib.mkOption {
> +            type = lib.types.str;
> +            default = "::1";

Is it possible to have no default in the NixOS module? One of the issues that break UNIX sockets with conduwuit using the Conduit module is because the module forcefully listens on `[::1]:6167` if you don't specify `address`, but we can't listen on both TCP and UNIX at the same time when listening on a UNIX socket requires `address` to not be filled out / populated.

Basically, a working UNIX socket example in conduwuit would be:

```
#address = "127.0.0.1"
#port = 6167
unix_socket_path = "/run/conduwuit/conduwuit.sock"
```

The Conduit module forces this config which **does** not work:
```
address = "::1"
port = 6167
unix_socket_path = "/run/conduwuit/conduwuit.sock"
```
