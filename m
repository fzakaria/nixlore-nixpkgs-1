From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 20:03:25 +0000
Message-ID: <385960.rc2094199750@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2848384771@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2848384771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094199750
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash
> @@ -0,0 +1,40 @@
> +# shellcheck shell=bash
> +
> +# getMapKeys
> +# Appends a sorted array of the keys of the input associative array to the output arrray.
> +#

I'm not sure how generally useful this specific behavior is. Aka, we take the existing output array and append a sorted list of keys from the input array to it - but the end result is not necessarily sorted at all.

This seems to be very specific to the use case of... applying this to an empty output array.

How about we remove the sorting step and do that at the call-site?

So:
```diff
-  local -a sortedExpectedKeys=()
-  getMapKeys "${!expectedMapRef}" sortedExpectedKeys
+  getMapKeys "${!expectedMapRef}" expectedKeys
+  sortArray expectedKeys sortedExpectedKeys
```

But once we're at this stage, the `getMapKeys` call is not much more than this:

```bash
expectedKeys=("${!expectedMapRef[@]}")
```

Thus... I'm questioning whether `getMapKeys` is actually a useful function to have at all. It replaces a one-liner with a lot of code.
