From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: automatically import system certificates
Date: Sat, 10 May 2025 14:53:15 +0000
Message-ID: <405873.rc2083214337@nixpkgs.nixlore.dev>
In-Reply-To: <405873.patch.720bde377b52@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev> <405873.patch.720bde377b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873#discussion_r2083214337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1205,6 +1205,8 @@ in
>  
>                ${lib.getExe occ} upgrade
>  
> +              ${lib.getExe occ} security:certificates:import /etc/ssl/certs/ca-certificates.crt

Hmm, this only _adds_ stuff from the system-wide ca bundle, right?

Is there a particular reason Nextcloud does this on its own? Is it an option to somehow make it use the global store only? Otherwise, the settings from `security.pki.caCertificateBlacklist` wouldn't be propagated to Nextcloud.

Also, I think we need something like `restartTriggers = [ config.environment.etc."ssl/certs/ca-certificates.crt".source ]` in here to make sure changes to only the ca bundle actually trigger a change here.
