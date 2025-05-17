From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 20:11:59 +0000
Message-ID: <385960.rc2094200907@nixpkgs.nixlore.dev>
In-Reply-To: <385960.patch.38a823246126@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.patch.38a823246126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094200907
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/sortArray/sortArray.bash b/pkgs/build-support/setup-hooks/arrayUtilities/sortArray/sortArray.bash
> @@ -0,0 +1,43 @@
> +# shellcheck shell=bash
> +
> +# sortArray
> +# Sorts inputArrRef and stores the result in outputArrRef.

I think the name of the function should give a hint about whether it's to be expected in place or not.

Various stdenv bash functions follow this pattern: `prependToVar`, `appendToVar`, `concatTo`, etc.

So if we stick with this approach, maybe `sortArrayInto`?

Although I wonder whether "sort in place" would be nicer. I think it's more common to want that, and if you want non-inplace behavior, you can make a copy of an array with basiy bash syntax easily.
