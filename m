From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: use finalAttrs
Date: Sat, 14 Jun 2025 15:21:12 +0000
Message-ID: <416413.rc2146997112@nixpkgs.nixlore.dev>
In-Reply-To: <416413.rc2146940729@nixpkgs.nixlore.dev>
References: <416413@nixpkgs.nixlore.dev> <416413.rc2146940729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416413#discussion_r2146997112
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -31,187 +31,184 @@ let
> [...]
> +    + lib.optionalString (stdenv.hostPlatform.isDarwin) " -Wno-error=macro-redefined";
> +
> +  hardeningDisable = [
> +    "format"
> +    "fortify"
> +  ];
> +
> +  installPhase = ''

I agree we should fix this, but it's unrelated to this PR's changes and focus.
