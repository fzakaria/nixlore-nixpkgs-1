From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Sun, 27 Oct 2024 15:36:10 +0000
Message-ID: <344796.rc1818125973@nixpkgs.nixlore.dev>
In-Reply-To: <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1818125973
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +      else
> +        "Navicat Premium is a database development tool that allows you to simultaneously connect to MySQL, PostgreSQL, MongoDB, MariaDB, SQL Server, Oracle, SQLite, and Redis databases from a single application";
> +    mainProgram = "navicat";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ aucub ];
> +    platforms = with lib.platforms; linux ++ darwin;
> +    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);

```suggestion
    platforms = [ "x86_64-linux" ];
```
