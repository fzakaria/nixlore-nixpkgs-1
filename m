From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 16:03:11 +0000
Message-ID: <385960.rc2140561905@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094199750@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094199750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140561905
X-GitHub-Login: ConnorBaker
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

I've changed `getMapKeys` to be non-appending just like `sortArray`.

The reasoning for using `getMapKeys` is precisely because the results keys are sorted -- the order of iteration on associative maps isn't guaranteed to be consistent, and when/since these scripts can be used by testers, stomping out non-determinism is important to me. As an added benefit it checks that the arguments provided are of correct type (unlike native parameter expansion which will accept expansions of strings).
