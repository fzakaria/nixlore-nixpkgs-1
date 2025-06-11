From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 16:10:59 +0000
Message-ID: <385960.rc2140583391@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094199750@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094199750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140583391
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

> The reasoning for using `getMapKeys` is precisely because the results keys are sorted -- the order of iteration on associative maps isn't guaranteed to be consistent, and when/since these scripts can be used by testers, stomping out non-determinism is important to me.

This seems important enough for me to reflect in the name somehow. `getMapKeys` doesn't sell that, yet, when you're just reading that, you'll most likely be "yeah, fine, but I can just do it natively as well".

`getMapKeysSorted`, `getMapKeysReproducible`, I don't know, something to sell that idea?
