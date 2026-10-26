From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 07:30:29 +0000
Message-ID: <363992.rc4374863330@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4374863330
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      ./node_modules/.bin/surfer ci --brand release --display-version ${version}
> +      SURFER_NO_TRACKED_PATCHES=1 npm run import
> +      python scripts/update_en_US_packs.py

non blocker: can we bring over the multi lang packaging from #578360 ? `update_en_US_packs.py` of course does not provide the full locale prep and packaging.

that impl fetches the mozilla translations at whatever Zen's pinned hash is, combines them with the Zen translations and runs `mach package-multi-locale` which preserves `MOZ_CHROME_MULTILOCALE` through install. this would be very nice to have.

this can be handled in a follow up, i wouldn't treat it as a blocker.
