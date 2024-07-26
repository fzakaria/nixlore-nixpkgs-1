From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cgroup-utils: remove nose dependency and modernize
Date: Fri, 26 Jul 2024 22:44:05 +0000
Message-ID: <330287.rc1693659910@nixpkgs.nixlore.dev>
In-Reply-To: <330287.patch.62e632d4308b@nixpkgs.nixlore.dev>
References: <330287@nixpkgs.nixlore.dev> <330287.patch.62e632d4308b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330287#discussion_r1693659910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -29,11 +18,27 @@ buildPythonPackage rec {
> [...]
> +    homepage = "https://github.com/peo3/cgroup-utils";
>      mainProgram = "cgutil";
> -    maintainers = with maintainers; [ layus ];
> -    platforms = platforms.linux;
> -    license = licenses.gpl2;
> +    maintainers = with lib.maintainers; [ layus ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
