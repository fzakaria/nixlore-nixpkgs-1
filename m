From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Libedit: update and adopt
Date: Tue, 13 Feb 2024 19:09:51 +0000
Message-ID: <278061.rc1488447780@nixpkgs.nixlore.dev>
In-Reply-To: <278061.rc1488316472@nixpkgs.nixlore.dev>
References: <278061@nixpkgs.nixlore.dev> <278061.rc1488316472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278061#discussion_r1488447780
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedit/package.nix b/pkgs/by-name/li/libedit/package.nix
> @@ -1,43 +1,56 @@
> [...]
> +       This is an autotool- and libtoolized port of the NetBSD Editline library
> +       (libedit). This Berkeley-style licensed command line editor library
> +       provides generic line editing, history, and tokenization functions,
> +       similar to those found in GNU Readline.
> +    '';
> +    license = with lib.licenses; [ bsd3 ];
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    platforms = lib.platforms.all;

`with lib;` and `with pkgs;` is generally a anti-pattern since it become impossible to statically determine where the names are defined. using `lib.something` or `inherit (lib) something` allows LSP tooling to help you
