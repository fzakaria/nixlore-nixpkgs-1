From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Fri, 11 Apr 2025 08:09:49 +0000
Message-ID: <369520.rc2039032046@nixpkgs.nixlore.dev>
In-Reply-To: <369520.patch.2461fe141efe@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev> <369520.patch.2461fe141efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#discussion_r2039032046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    platforms =
> +      with lib.platforms;
> +      cygwin
> +      ++ freebsd
> +      ++ illumos
> +      ++ linux
> +      ++ lib.platforms.netbsd # otherwise netbsd from the function arguments is used
> +      ++ openbsd;

Where did `badPlatforms` go?
