From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't install loadables dir for static build
Date: Tue, 12 Dec 2023 22:15:44 +0000
Message-ID: <270975.rc1424632754@nixpkgs.nixlore.dev>
In-Reply-To: <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev> <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975#discussion_r1424632754
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -87,8 +91,14 @@ stdenv.mkDerivation rec {
>      "bash_cv_termcap_lib=libncurses"
>    ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
>      "--disable-nls"
> +    "--enable-static-link"

musl != static.  There's dynamically linked musl, and non-musl static builds.  This should check `isStatic`.
