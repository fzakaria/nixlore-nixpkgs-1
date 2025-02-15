From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tinyssh: 20241201 -> 20250201; clean up
Date: Sat, 15 Feb 2025 21:54:47 +0000
Message-ID: <382402.rc1957197607@nixpkgs.nixlore.dev>
In-Reply-To: <382402.patch.b0fcfd46b534@nixpkgs.nixlore.dev>
References: <382402@nixpkgs.nixlore.dev> <382402.patch.b0fcfd46b534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382402#discussion_r1957197607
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

Is this related to the update or an independent change? i.e. is DESTDIR not supported after the update anymore? Or could that change be made before already?
