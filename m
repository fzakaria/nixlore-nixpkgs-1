From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Tue, 13 Aug 2024 12:58:37 +0000
Message-ID: <325479.rc1715251374@nixpkgs.nixlore.dev>
In-Reply-To: <325479.rc1712761558@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.rc1712761558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1715251374
X-GitHub-Login: roberth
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

I see, but then readers have to understand the warning. I believe "doing it right" is simpler.
