From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sun, 07 Jul 2024 07:27:40 +0000
Message-ID: <322573.rc1667627245@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667627245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +            *CYGWIN*) basedir=`cygpath -w "$basedir"`;;
> +        esac
> +
> +        if [ -z "$NODE_PATH" ]; then
> +            export NODE_PATH="WRANGLER_PATH/lib/node_modules:WRANGLER_PATH/lib/packages/wrangler/node_modules"
> +        else
> +            export NODE_PATH="WRANGLER_PATH/lib/node_modules:WRANGLER_PATH/lib/packages/wrangler/node_modules:$NODE_PATH"
> +        fi

Is this executable eventually designed to interact with the calling environment's `$NODE_PATH`?
