From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 24 Mar 2025 03:42:34 +0000
Message-ID: <355716.rc2009413835@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2009245884@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2009245884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009413835
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +                  Unix socket file path to listen on, default empty, set it to non empty to enable unix socket.
> +                '';
> +              };
> +              unix_file_perm = lib.mkOption {
> +                type = lib.types.nullOr lib.types.str;
> +                default = null;
> +                description = ''
> +                  Unix socket file permission, set to the appropriate permissions.

The upstream doesn't provide documentation on this. From the code [here](https://github.com/AlistGo/alist/blob/32890da29f72e380ffd6e64df4a693e5cd4f3baa/cmd/server.go#L82), it seems to be in octal format, like `0644`.
