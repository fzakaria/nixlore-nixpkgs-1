From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 15:56:58 +0000
Message-ID: <405607.rc2098335837@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098312221@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098312221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098335837
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -381,6 +383,7 @@ in
>            APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
>            APP_LOG_DIR = "${cfg.dataDir}/var/log";
>          };
> +        phpPackage = lib.mkDefault pkgs.php83;

Hi @superherointj ! :wave: Thanks for the review.

I first tried this by only updating the davis package, but without this `phpPackage` line above, phpfpm would default to php84, which is no good.

So I do believe the `phpPackage` option to phpfpm is required, however if we can reference it via the davis package that would be more ideal!
