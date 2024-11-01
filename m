From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Fri, 01 Nov 2024 14:45:20 +0000
Message-ID: <326772.rc1825905836@nixpkgs.nixlore.dev>
In-Reply-To: <326772.rc1825755351@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.rc1825755351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1825905836
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    cc s7.c -o s7-nrepl \
> +        -O2 -I. \
> +        -Wl,-export-dynamic \
> +        -lm -ldl \
> +        -DWITH_MAIN \
> +        -DWITH_NOTCURSES -lnotcurses-core \
> +        -DS7_LOAD_PATH=\"$out/share/s7/scm\"

s7 has two REPLs. `WITH_MAIN` only it builds the older one, `WITH_NOTCURSES` in addition it builds the newer one. The older one has runtime dependencies, which is built with itself in the later commands.
