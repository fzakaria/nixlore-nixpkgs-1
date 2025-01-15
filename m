From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixos/matomo: fix service failure when not fully set up
Date: Wed, 15 Jan 2025 21:24:47 +0000
Message-ID: <374116.rc1917353039@nixpkgs.nixlore.dev>
In-Reply-To: <374116.patch.ddbe88f0ecbf@nixpkgs.nixlore.dev>
References: <374116@nixpkgs.nixlore.dev> <374116.patch.ddbe88f0ecbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374116#discussion_r1917353039
X-GitHub-Login: getchoo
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

On second thought: it seems matomo 4 is still the default on NixOS stable. Would this extra condition prevent pending DB upgrades from continuing in that version?
