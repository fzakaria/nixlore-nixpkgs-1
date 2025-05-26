From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Mon, 26 May 2025 05:30:02 +0000
Message-ID: <397937.rc2106541192@nixpkgs.nixlore.dev>
In-Reply-To: <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev> <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#discussion_r2106541192
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-hop/package.nix b/pkgs/by-name/ap/apache-hop/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      --run 'set -u' \
> +      --set HOP_JAVA_HOME "${jre}" \
> +      --run '# Set the library search path, so that SWT and GLib will be found:
> +             export LD_LIBRARY_PATH="''${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}${swtLibDir}:${glibLibDir}"
> +
> +             # Set up the below directory paths relative to $XDG_CONFIG_HOME
> +             # but fall back to ~/.config if the former is not set:
> +             XDG_CONFIG_HOME="''${XDG_CONFIG_HOME:-$HOME/.config}"

Should we change this to `export` `XDG_CONFIG_HOME` here? (Even though Hop seems to ignore it — I'm only setting it here to be able to set the (exported) variables below.)

If not, should it be renamed to e.g. `HOP_RUNTIME_DIRECTORIES_BASE`?
