From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Tue, 29 Oct 2024 11:37:16 +0000
Message-ID: <326772.rc1820631449@nixpkgs.nixlore.dev>
In-Reply-To: <326772.rc1819648921@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.rc1819648921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1820631449
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +        -lm \
> +        -ldl \
> +        -DWITH_MAIN \
> +        -DWITH_NOTCURSES \
> +        -lnotcurses-core
> +
> +    runHook postBuild
> +  '';

It builds `nrepl` that is embedded in the upstream code.  (sorry I'm not able to build the older `repl`.) The REPL is optional, indeed, but it is so feature-rich that it looks like more a Emacs-style TUI text editor rather than other Scheme REPLs, some of which can't even handle arrow keys. It would be absolutely a pity if the interactive environment just sank into a code tree of someone else and did not show up as itself.
