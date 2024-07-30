From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 21:47:04 +0000
Message-ID: <325541.rc1697640872@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695166978@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695166978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697640872
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,421 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    systemd.tmpfiles.rules = [
> +      "L+ ${staticRoot} - - - - ${finalPackage.static}/static"
> +      "L+ ${compressRoot} - - - - ${finalPackage.static}/compressor-cache"
> +      "L+ ${settingsDir} - - - - ${settings_py}"
> +    ];

I remove staticRoot and compressRoot, these where indeed unnecessary remnants.
