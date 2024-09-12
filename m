From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocom: support aarch64 darwin high baud rate
Date: Thu, 12 Sep 2024 15:35:39 +0000
Message-ID: <341287.rc1757122723@nixpkgs.nixlore.dev>
In-Reply-To: <341287.rc1756808079@nixpkgs.nixlore.dev>
References: <341287@nixpkgs.nixlore.dev> <341287.rc1756808079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341287#discussion_r1757122723
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/picocom/default.nix b/pkgs/tools/misc/picocom/default.nix
> @@ -18,6 +19,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    # support high baud rates on Apple arm64 processor
> +    # https://github.com/npat-efault/picocom/pull/129
> +    (fetchpatch {
> +      url = "https://github.com/npat-efault/picocom/commit/f806bf28266cccdb75ba89d754de8d8fa64c6127.patch";
> +      hash = "sha256-shAJHr0sgzGu7LInP1d9NXPA1A8uXr0RUQOgsH6JYQw=";
> +    })

I was also sceptical since I’d never seen it happen until https://github.com/NixOS/nixpkgs/pull/123456 was arbitrarily pulled out of a hat for me – you can see the old commits there are 404s now. For long‐dormant PRs it’s admittedly not a significant risk, so I probably over‐bikeshedded here, sorry. (And FODs in general are a big risk anyway – probably we need some automated checking for things like this, though Nix being dynamic makes it hard. I’ve had thoughts about a `fetchGitHubPR` with a caching MITM that could paper over the problems here.)
