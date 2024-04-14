From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sun, 14 Apr 2024 13:27:44 +0000
Message-ID: <302136.rc1564725613@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1564725613
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +  artisan = "${cfg.package}/artisan";
> +
> +  env-file-values = filterAttrs (n: v: hasSuffix "_FILE" n) cfg.settings;
> +  env-nonfile-values = filterAttrs (n: v: ! hasSuffix "_FILE" n) cfg.settings;
> +
> +  fileenv-func = ''
> +    ${concatLines (mapAttrsToList
> +      (n: v: "export ${n}=\"${toString v}\"")

I'd use `lib.strings.toShellVars` + `lib.concatMapStringsSep "\n" (v: "export ${v}") attrNames`
