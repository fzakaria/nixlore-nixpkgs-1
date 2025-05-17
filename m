From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 20:16:26 +0000
Message-ID: <385960.rc2094201507@nixpkgs.nixlore.dev>
In-Reply-To: <385960.patch.38a823246126@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.patch.38a823246126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094201507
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
> +#
> +# Arguments:
> +# - inputArrRef: a reference to an array (not mutated, may alias outputArrRef)
> +# - outputArrRef: a reference to an array (mutated only by appending, may alias inputArrRef)

I'd argue the same as before, that "appending a sorted something to something else that exists, without promising anything about the overall sorting property of the result"... is probably not what's useful generally.

If you don't want to go "sort in place", then you should consider to *replace* the output variable with the sorted input, which would also allow simple in-place sorting by doing `sortArrayInto a a`.
