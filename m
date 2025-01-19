From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sun, 19 Jan 2025 22:45:58 +0000
Message-ID: <296769.rc1921649492@nixpkgs.nixlore.dev>
In-Reply-To: <296769.patch.2b6800a59b3f@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev> <296769.patch.2b6800a59b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#discussion_r1921649492
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -451,6 +451,96 @@ rec {
> [...]
> +        chain only, one problem remains. Every method invocation has to produce
> +        a new, immutable state value, which means copying the whole state up to
> +        that point.
> +  */
> +  encapsulate =
> +    layerZero:
> +    let
> +      fixed = layerZero ({ extend = f: encapsulate (extends f layerZero); } // fixed);

This forms the new fixpoint.
