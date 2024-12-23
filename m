From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Mon, 23 Dec 2024 17:22:34 +0000
Message-ID: <355232.rc1895973257@nixpkgs.nixlore.dev>
In-Reply-To: <355232.patch.cacb84d79c90@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.patch.cacb84d79c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1895973257
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binexport/package.nix b/pkgs/by-name/bi/binexport/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +        binexport.override { enableIDA = true; }
> +      ```
> +      Note that this would render the entire package unfree and non-redistributable
> +      due to the closed-source, proprietary nature of IDA and its SDK.
> +    '';
> +    homepage = "https://github.com/google/binexport";
> +    license = with lib.licenses; [ asl20 ];
> +    platforms = with lib.platforms; lib.intersectLists x86 (unix ++ windows);

The issue with architectures only contrains ida-pro. I believe binexport and bindiff and binaryninja-api can be compiled on all platforms (linux, windows, macos).
Other than that, I'd be happy to approve this PR.
