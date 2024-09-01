From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Sun, 01 Sep 2024 13:34:06 +0000
Message-ID: <328634.rc1740106533@nixpkgs.nixlore.dev>
In-Reply-To: <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev> <328634.patch.94db46ecadfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#discussion_r1740106533
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  composerNoDev = false;
> +
> +  vendorHash = "sha256-ZuEEcFT+q49CCooEwdiu2Co345s0ZCC7jeEksi6A99A=";
> +
> +  postInstall = ''
> +    cp -r $out/share/php/hmr_enabler/* $out/

Is `buildComposerProject` always installing into `/share/...`? In that case you may also override `installPhase` itself, undoing the installPhase in postInstall seems kinda ugly to me.
