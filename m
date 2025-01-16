From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixos/matomo: fix service failure when not fully set up
Date: Thu, 16 Jan 2025 09:37:27 +0000
Message-ID: <374116.rc1918129636@nixpkgs.nixlore.dev>
In-Reply-To: <374116.rc1917353039@nixpkgs.nixlore.dev>
References: <374116@nixpkgs.nixlore.dev> <374116.rc1917353039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374116#discussion_r1918129636
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -183,7 +183,10 @@ in {
>              chmod -R u+rwX,g+rwX,o-rwx "${dataDir}"
>  
>              # check whether user setup has already been done
> -            if test -f "${dataDir}/config/config.ini.php"; then
> +            if test -f "${dataDir}/config/config.ini.php" &&
> +              # since matomo-5.2.0, the config.ini.php is already created at first

No, that is unproblematic for version 4. Matomo 4 only creates the config.ini.php file after a successful installation, and that file then already contains the database section. So this execution guard works correctly.
