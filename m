From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Fri, 27 Jun 2025 09:39:59 +0000
Message-ID: <380842.rc2171419076@nixpkgs.nixlore.dev>
In-Reply-To: <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev> <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#discussion_r2171419076
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -27,6 +27,8 @@
>    tzdata,
>    which,
>    zlib,
> +  # https://github.com/crystal-lang/crystal/issues/12299
> +  withRepl ? stdenv.hostPlatform.isx86_64,

Feel free to suggest a better name for `withRepl`. While I only considered REPL use cases, the upstream commit log mentions other uses. :bow:

https://github.com/crystal-lang/crystal/commit/c2be6220b1745a5948e8fff90ab96a30a1902c56
