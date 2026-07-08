From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Wed, 08 Jul 2026 19:54:01 +0000
Message-ID: <420636.rc3546862149@nixpkgs.nixlore.dev>
In-Reply-To: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r3546862149
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Shell-extensible fetching utility aiming to be a spiritual successor to crfetch, written in crystal";
> +    mainProgram = "exfetch";
> +    homepage = "https://codeberg.org/Izder456/exfetch";
> +    license = lib.licenses.isc;
> +    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];

let's rather list the [supported platforms](https://codeberg.org/Izder456/exfetch/src/tag/1.7#headline-2) explicitly
```suggestion
    platforms = with lib.platforms; linux ++ freebsd ++ openbsd ++ netbsd;
```
(no GhostBSD in platforms, but it's a FreeBSD distro anyway, not a separate OS)
