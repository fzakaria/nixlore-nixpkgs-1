From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] fetchers: uniformly support the `hash` attribute
Date: Tue, 24 Sep 2024 22:34:58 +0000
Message-ID: <342173.rc1774170008@nixpkgs.nixlore.dev>
In-Reply-To: <342173.patch.7c19bb37a30e@nixpkgs.nixlore.dev>
References: <342173@nixpkgs.nixlore.dev> <342173.patch.7c19bb37a30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342173#discussion_r1774170008
X-GitHub-Login: philiptaron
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

Others have defaults of `lib.fakeHash` and `null` here; why did this one get no default?
