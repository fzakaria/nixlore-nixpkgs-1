From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Sun, 27 Apr 2025 15:34:52 +0000
Message-ID: <402298.rc2062660889@nixpkgs.nixlore.dev>
In-Reply-To: <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062660889
X-GitHub-Login: wolfgangwalther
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

This is what `lib.systems.systemToAttrs` does, we can call it here.

```suggestion
      hostPlatform = lib.systems.systemToAttrs parameters.hostPlatform;
      buildPlatform = lib.systems.systemToAttrs parameters.buildPlatform;
```
