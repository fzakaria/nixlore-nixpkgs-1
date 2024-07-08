From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysql-shell-innovation: 8.4.0 -> 9.0.0,mysql-shell_8: init at 8.4.1,mysql-shell: point to mysql-shell_8
Date: Mon, 08 Jul 2024 05:02:58 +0000
Message-ID: <324270.rc1667996220@nixpkgs.nixlore.dev>
In-Reply-To: <324270.rc1667708916@nixpkgs.nixlore.dev>
References: <324270@nixpkgs.nixlore.dev> <324270.rc1667708916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324270#discussion_r1667996220
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/8.nix b/pkgs/development/tools/mysql-shell/8.nix
> @@ -34,41 +33,49 @@
> [...]
>    sourceRoot = "mysql-shell-${finalAttrs.version}-src";
>  
>    postUnpack = ''
> -    mv mysql-${finalAttrs.version} mysql
> +    mv mysql-${mysqlServerVersion} mysql
>    '';
>  
> +  patches = lib.optionals stdenv.isDarwin [

In fact, I am not very sure either; it seems that this change was intentionally made by the MySQL Shell Team. It might be a permanent modification. Obviously, it will affect Nix on Darwin.
