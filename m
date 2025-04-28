From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Mon, 28 Apr 2025 06:08:53 +0000
Message-ID: <402298.rc2062944726@nixpkgs.nixlore.dev>
In-Reply-To: <402298.rc2062660889@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.rc2062660889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062944726
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      config = removeAttrs parameters [ "hostPlatform" "buildPlatform" "overlays" "crossOverlays" ];
> +
> +      # From what I understand, elaboration isn't necessarily idempotent or good.
> +      # For now we'll just do the minimum.
> +      elaborateSomewhat = platform: if isString platform then { system = platform; } else platform;
> +
> +      hostPlatform = elaborateSomewhat parameters.hostPlatform;
> +      buildPlatform = elaborateSomewhat parameters.buildPlatform;

I vaguely remembered, but I didn't take the time to look up the new proper solution yet :heart:
