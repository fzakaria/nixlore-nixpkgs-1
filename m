From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winhelpcgi: remove override libpng
Date: Sun, 31 Dec 2023 15:15:50 +0000
Message-ID: <270123.rc1438897474@nixpkgs.nixlore.dev>
In-Reply-To: <270123.rc1438670763@nixpkgs.nixlore.dev>
References: <270123@nixpkgs.nixlore.dev> <270123.rc1438670763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270123#discussion_r1438897474
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/winhelpcgi/default.nix b/pkgs/development/tools/winhelpcgi/default.nix
> @@ -9,15 +10,14 @@
> [...]
> -
>      homepage = "http://www.herdsoft.com/linux/produkte/winhelpcgi.html";
> -
>      license = lib.licenses.gpl2Only;
> -
>      maintainers = [ lib.maintainers.shlevy ];
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.isAarch64;

I wanted to write `linux`. thanks for finding this.
