From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Sun, 12 Oct 2025 18:32:16 +0000
Message-ID: <418378.rc2424764295@nixpkgs.nixlore.dev>
In-Reply-To: <418378.patch.e739c5d78db4@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.patch.e739c5d78db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2424764295
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1125,6 +1125,26 @@ in
> [...]
> +              lib.versionAtLeast overridePackage.version "32.0.0"
> +              || (cfg.config.adminuser != null && cfg.config.adminpassFile != null);
> +            message = ''
> +              Disabling initial admin user creation is only available on Nextcloud >= 32.0.0.
> +            '';
> +          }
> +          {
> +            assertion = cfg.config.adminuser != null || cfg.config.adminpassFile == null;

I think this is way easier to understand when using the equivalent implication `adminuser == null -> adminpassFile == null`.

One question (doesn't necessarily need to be addressed in this PR): how are we going forward with this? Should we make the option defaults maybe depend on system.stateVersion or something? I'd like to see adminpassFile go.
