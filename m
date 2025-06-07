From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:00:23 +0000
Message-ID: <389114.rc2133819349@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133819349
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +
> +        Secret tokens should be specified using {option}`environmentFile`
> +        instead
> +      '';
> +    };
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.path;

`lib.types.path` is a bit of a footgun: when somebody places a paht literal here, the directory will be copied into the store (given we do `"${cfg.dataDir}"` below.

These days we have `pathWith { inStore = false; absolute = true; }` for this use-case.

This also applies to environmentFile.
