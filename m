From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Sun, 27 Apr 2025 15:37:43 +0000
Message-ID: <402298.rc2062661512@nixpkgs.nixlore.dev>
In-Reply-To: <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062661512
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      hostPlatform = elaborateSomewhat parameters.hostPlatform;
> +      buildPlatform = elaborateSomewhat parameters.buildPlatform;
> +
> +      isCross = parameters?buildPlatform && ! lib.systems.equals hostPlatform buildPlatform;
> +    in
> +      import ../top-level/default.nix {
> +        localSystem = elaborateSomewhat (if isCross then parameters.buildPlatform else parameters.hostPlatform);
> +        ${if isCross then "crossSystem" else null} = elaborateSomewhat parameters.hostPlatform;

We already elaborated-somewhat above, so this could just be:

```suggestion
        localSystem = if isCross then buildPlatform else hostPlatform;
        ${if isCross then "crossSystem" else null} = hostPlatform;
```
