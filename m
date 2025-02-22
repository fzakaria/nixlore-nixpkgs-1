From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Sat, 22 Feb 2025 17:20:30 +0000
Message-ID: <383648.rc1966563437@nixpkgs.nixlore.dev>
In-Reply-To: <383648.patch.043453c44422@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.patch.043453c44422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1966563437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -44,74 +35,67 @@ let
> [...]
> +  npm_config_nodedir = nodejs;
> +  npm_config_node_gyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +  NODE_ENV = "production";
> +  PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  NIX_NODEJS_BUILDNPMPACKAGE = "1";

It'd be nice to put a comment for this one as it is rarely used in Nixpkgs, and it is not documented unfortunately.
