From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tinyssh: 20241201 -> 20250201; clean up
Date: Sat, 15 Feb 2025 22:08:46 +0000
Message-ID: <382402.rc1957199615@nixpkgs.nixlore.dev>
In-Reply-To: <382402.rc1957197607@nixpkgs.nixlore.dev>
References: <382402@nixpkgs.nixlore.dev> <382402.rc1957197607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382402#discussion_r1957199615
X-GitHub-Login: wolfgangwalther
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

Ah, so you are fixing a problem that didn't result in a build failure here? Yeah, that would be better in a separate commit for visibility. And it would be good to have a small explanation in the commit message what was wrong and how it's better now.
