From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.4
Date: Thu, 11 Apr 2024 08:17:18 +0000
Message-ID: <301804.rc1560623264@nixpkgs.nixlore.dev>
In-Reply-To: <301804.patch.b3642388fe18@nixpkgs.nixlore.dev>
References: <301804@nixpkgs.nixlore.dev> <301804.patch.b3642388fe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301804#discussion_r1560623264
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -391,7 +391,8 @@ in {
>          RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
>          RestrictNamespaces = true;
>          LockPersonality = true;
> -        MemoryDenyWriteExecute = true;
> +        # we need to disable MemoryDenyWriteExecute for keydb
> +        MemoryDenyWriteExecute = cfg.package != pkgs.keydb;

I'd rather go with comparing `pname` rather than the entire package
