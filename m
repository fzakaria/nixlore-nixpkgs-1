From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix flaky test
Date: Tue, 26 Nov 2024 16:22:09 +0000
Message-ID: <358227.rc1858851394@nixpkgs.nixlore.dev>
In-Reply-To: <358227.rc1858849744@nixpkgs.nixlore.dev>
References: <358227@nixpkgs.nixlore.dev> <358227.rc1858849744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358227#discussion_r1858851394
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -44,5 +44,10 @@ buildNodejs {
>        stripLen = 1;
>        hash = "sha256-6y3aEqxNC4iTQEv1oewodJrhOHxjp5xZMq1P1QL94Rg=";
>      })
> +    # fixes test failure, remove once included in release
> +    (fetchpatch {
> +      url = "https://github.com/nodejs/node/commit/b6fe731c55eb4cb9d14042a23e5002ed39b7c8b7.patch";

Not with `fetchpatch` (rather than `fetchpatch2`), as it turns out. You get to choose between stripping `index` lines properly and handling renames…

(But it probably makes sense to keep to `fetchpatch2` in these files since they’re already using it?)
