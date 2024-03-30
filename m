From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Sat, 30 Mar 2024 07:24:03 +0000
Message-ID: <298740.rc1545189537@nixpkgs.nixlore.dev>
In-Reply-To: <298740.rc1544941416@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.rc1544941416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1545189537
X-GitHub-Login: felixsinger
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

Thanks!
