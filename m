From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tinyssh: 20241201 -> 20250201; clean up
Date: Sat, 15 Feb 2025 22:04:46 +0000
Message-ID: <382402.rc1957199208@nixpkgs.nixlore.dev>
In-Reply-To: <382402.rc1957197607@nixpkgs.nixlore.dev>
References: <382402@nixpkgs.nixlore.dev> <382402.rc1957197607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382402#discussion_r1957199208
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyssh/package.nix b/pkgs/by-name/ti/tinyssh/package.nix
> @@ -7,23 +7,18 @@
> [...]
> -    echo /bin       > conf-bin
> -    echo /share/man > conf-man
> -  '';
> -
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
>  
> -  DESTDIR = placeholder "out";
> +  installFlags = [ "PREFIX=$(out)" ];

I assumed that the Makefile was re‐written in this release, but it turns out that the change was introduced with version 20241201 already: https://github.com/janmojzis/tinyssh/compare/20240101...20241201#diff-76ed074a9305c04054cdebb9e9aad2d818052b07091de1f20cad0bbac34ffb52

I could split this off into a separate commit, in case someone would like to build version 20241201 with the correct output paths. It looks like everything is installed to `/usr/local` with the package currently in master.
