From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Fri, 29 Mar 2024 23:10:23 +0000
Message-ID: <298740.rc1544941416@nixpkgs.nixlore.dev>
In-Reply-To: <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1544941416
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -261,7 +267,7 @@ in
>    config = mkIf cfg.enable {
>  
>      assertions = [
> -      { assertion = cfg.database.passwordFile != null || cfg.database.socket != null;
> +      { assertion = cfg.database.type != "sqlite3" && (cfg.database.passwordFile != null || cfg.database.socket != null);

This assertion will always fail if the database type is `sqlite3`.

You could fix it using by using the logical implication operator instead.
```suggestion
      { assertion = cfg.database.type != "sqlite3" -> (cfg.database.passwordFile != null || cfg.database.socket != null);
```
