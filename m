From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Wed, 16 Apr 2025 04:19:56 +0000
Message-ID: <345265.rc2046002445@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc2045769774@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc2045769774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r2046002445
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
> @@ -60,6 +60,7 @@
>    version,
>    hash,
>    url,
> +  withUnfree ? false,

The double negation seems a bit confusing? Keep in mind this is publicly facing (https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781814720) and not purely an internal implementation detail. In particular, there are at least [3 packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+withunfree&type=code) using `withUnfree` (including ffmpeg) but _no_ packages using `withoutUnfree`.
