From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 22:03:22 +0000
Message-ID: <408421.rc2119643278@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2119632200@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2119632200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119643278
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,360 @@
> [...]
> +        # consider the service to be active after process exits, so it can be
> +        # reloaded
> +        RemainAfterExit = true;
> +      };
> +
> +      reload = ''
> +        cat ${patchFile} | ${lib.getExe cfg.package} patch
> +        cat ${patchFile} | ${lib.getExe cfg.package} sync

ah yes quite right. Forgot what I did a month ago
