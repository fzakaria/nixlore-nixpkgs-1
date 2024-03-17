From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:00:56 +0000
Message-ID: <296581.rc1527462257@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.c4c830967bda@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.c4c830967bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527462257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  configureFlags = ["--with-filemon=no"];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    sh ./make-bootstrap.sh

Is assume in these type of derivation from bsd or is it bash?
