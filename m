From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] fetchers: uniformly support the `hash` attribute
Date: Mon, 30 Dec 2024 13:43:34 +0000
Message-ID: <342173.rc1899553673@nixpkgs.nixlore.dev>
In-Reply-To: <342173.rc1774170008@nixpkgs.nixlore.dev>
References: <342173@nixpkgs.nixlore.dev> <342173.rc1774170008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342173#discussion_r1899553673
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix
> @@ -1,50 +1,36 @@
> [...]
> -  inherit preferLocalBuild;
> -}
> +lib.fetchers.withNormalizedHash { hashTypes = [ "sha1" "sha256" "sha512" ]; } (
> +  { ipfs
> +  , url            ? ""
> +  , curlOpts       ? ""
> +  , outputHash
> +  , outputHashAlgo

Because the fetcher was throwing without a hash set, so I preserved that behaviour.

PS: Sorry for getting back to you so late, I missed the “new message in issue/PR” thing as I was using a view filtered for open ones
