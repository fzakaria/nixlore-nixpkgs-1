From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Thu, 26 Oct 2023 14:28:13 +0000
Message-ID: <263149.rc1373273958@nixpkgs.nixlore.dev>
In-Reply-To: <263149.rc1373236252@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev> <263149.rc1373236252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#discussion_r1373273958
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mstflint/default.nix b/pkgs/tools/misc/mstflint/default.nix
> @@ -4,23 +4,84 @@
> [...]
>      zlib
> +    libxml2
> +    openssl
> +  ] ++ lib.optional (!minimalBuild) [
> +    boost.dev
> +    curl.dev
> +    expat.dev
> +    xz.dev

Without .dev I get issues like this:

```
checking for curl/curl.h... no
configure: error: cannot find curl/curl.h . this header is needed for compiling fw manager tool
error: build of '/nix/store/jmvwp6png1wahnmsfm85kyfdj5wzfkmw-mstflint-4.25.0-1.drv' on 'ssh://root@nixos-dev-01' failed: builder for '/nix/store/jmvwp6png1wahnmsfm85kyfdj5wzfkmw-mstflint-4.25.0-1.drv' failed with exit code 1
error: builder for '/nix/store/jmvwp6png1wahnmsfm85kyfdj5wzfkmw-mstflint-4.25.0-1.drv' failed with exit code 1;
       last 10 log lines:
       > ./configure: line 17095: ofed_info: command not found
       > ./configure: line 17096: ofed_info: command not found
       > ./configure: line 17105: test: 5.6: unary operator expected
       > checking for termios.h... yes
       > checking --enable-dc argument... yes
       > checking for zlib.h... yes
       > checking for uncompress in -lz... yes
       > checking --enable-fw-mgr argument... yes
       > checking for curl/curl.h... no
       > configure: error: cannot find curl/curl.h . this header is needed for compiling fw manager tool
       For full logs, run 'nix log /nix/store/jmvwp6png1wahnmsfm85kyfdj5wzfkmw-mstflint-4.25.0-1.drv'.
  ```
