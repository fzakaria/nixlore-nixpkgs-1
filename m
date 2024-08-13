From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Tue, 13 Aug 2024 07:35:02 +0000
Message-ID: <325479.rc1714816245@nixpkgs.nixlore.dev>
In-Reply-To: <325479.rc1712749174@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.rc1712749174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1714816245
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,141 @@ rec {
> [...]
> -    `g`
> -
> -    : 2\. Function argument
> +    : Each overlay function takes two arguments, `final` and `prev`, and returns an attribute set.
> +      - `final` is the result of the fixed-point function, with all overlays applied.
> +      - `prev` is the result of the previous overlay function.
>  
>      `final`

Yeah. When thinking about it. Both `final` and `prev` belong to the returned function. Which is an overlay again. I removed them from the input list; the introduction sentence already states that the return value is an overlay.
