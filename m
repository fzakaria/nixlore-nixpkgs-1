From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tart: 2.4.3 -> 2.6.0
Date: Mon, 26 Feb 2024 18:08:11 +0000
Message-ID: <279648.rc1503088490@nixpkgs.nixlore.dev>
In-Reply-To: <279648.patch.6311802022e5@nixpkgs.nixlore.dev>
References: <279648@nixpkgs.nixlore.dev> <279648.patch.6311802022e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279648#discussion_r1503088490
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
> @@ -10,11 +10,17 @@
> [...]
> +    binaryTarget = "arm64";
> +    throwError = throw "Unknown target ${binaryTarget} for tart package!";
> +    hash = {
> +        "arm64" = "sha256-QtVqgmjYpLAhFibW1DIVWNYiOjHB1X/YY6zRVB+1soA=";
> +    }.${binaryTarget} or throwError;
> +  in fetchurl {
> +      url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-${binaryTarget}.tar.gz";
> +      inherit hash;

Since tart is arm64-specific software (right? in any case we're not supporting any other platforms at the moment), I don't think we need this abstraction and can merely add arm64 into the URL:
```suggestion
  src = fetchurl {
      url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-arm64.tar.gz";
      hash = "sha256-QtVqgmjYpLAhFibW1DIVWNYiOjHB1X/YY6zRVB+1soA=";
```

EDIT: I see it supports x86 too now. But as long as we're not adding that in our package we can stick to the simple approach.
