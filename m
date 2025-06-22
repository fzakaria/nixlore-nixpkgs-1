From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Sun, 22 Jun 2025 16:10:30 +0000
Message-ID: <379994.rc2160392693@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2160318328@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2160318328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2160392693
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  postFixup =
> +    let
> +      script = writeShellScript "hyprpanel" ''
> +        if [ "$#" -eq 0 ]; then
> +          exec @out@/bin/.hyprpanel

We do a cp in the block below to get rid of the dependency on derivation that generated `writeShellScript` (it should be a build-time only dependency). So `placeholder "out"` refers to $out of `writeShellScript`'s derivation
