From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't install loadables dir for static build
Date: Wed, 13 Dec 2023 09:52:30 +0000
Message-ID: <270975.rc1425110370@nixpkgs.nixlore.dev>
In-Reply-To: <270975.rc1424632754@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev> <270975.rc1424632754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975#discussion_r1425110370
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -87,8 +91,14 @@ stdenv.mkDerivation rec {
>      "bash_cv_termcap_lib=libncurses"
>    ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
>      "--disable-nls"
> +    "--enable-static-link"

Thanks! Now checks for `isStatic`!
