From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Sat, 21 Sep 2024 11:43:14 +0000
Message-ID: <342521.rc1769542487@nixpkgs.nixlore.dev>
In-Reply-To: <342521.patch.55a45406a60c@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.patch.55a45406a60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1769542487
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -862,7 +862,8 @@ in {
>                `pkgs.nextcloud`.
>              ''
>            else if versionOlder stateVersion "24.05" then nextcloud27
> -          else nextcloud29
> +          else if versionOlder stateVersion "24.11" then nextcloud28
> +          else nextcloud30

I think we don't need the `else if` for `24.11` here, just do `else nextcloud30`: if you have a fresh NixOS install (i.e. stateVersion = 24.11) you ended up on nextcloud29 originally, so going straight to nextcloud30 is still safe since we move forward one major-release only.

Or am I missing something?
