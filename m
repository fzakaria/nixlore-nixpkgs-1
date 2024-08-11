From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Sun, 11 Aug 2024 15:21:21 +0000
Message-ID: <325479.rc1713007336@nixpkgs.nixlore.dev>
In-Reply-To: <325479.rc1712761558@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.rc1712761558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1713007336
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,141 @@ rec {
> [...]
> +        cPrev = prev.c; # The value of c before overlayB
> +      };
> +
> +      extensions = composeManyExtensions [ overlayA overlayB ];
> +
> +      # Calculate the fixed point of all composed overlays.
> +      # With an empty attribute set as the initial value.
> +      fixedpoint = lib.fix (final: extensions final {});

I would like to keep this example. The benefit of having this example is, that is doesn't require understanding `extends`, which would cause additional brainload and can be complicated. I thought of this example as something *educational* that works at the bare minimum required for understanding the concept.

Something like:

> [!WARNING]  
> This is a purely educational example
> The function doesn't include the initial attribute set into the fixed point.
> For a real world scenario the next example shows the correct usage.

This example helped me to understand how overlays work and i hope that it could serve as educational example but something not used in production.
