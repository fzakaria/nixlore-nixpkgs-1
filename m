From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for FFmpeg 7, round 1
Date: Tue, 10 Sep 2024 14:18:17 +0000
Message-ID: <340640.rc1752078504@nixpkgs.nixlore.dev>
In-Reply-To: <340640.rc1749752368@nixpkgs.nixlore.dev>
References: <340640@nixpkgs.nixlore.dev> <340640.rc1749752368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340640#discussion_r1752078504
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -7,18 +7,23 @@
>  
>  let
>    pname = "liquidsoap";
> -  version = "2.2.5";
> +  version = "2.3.x-unstable-2024-09-02";

It’s a bit subtle – usually `VERSION-unstable-YYYY-MM-DD` means an unstable version *after* `VERSION`. In this case, the version was after the birth of the `rolling-release-v2.3.x` branch and the marking of the 2.3.x release “series” as being available in alpha, but before the release of 2.3.0. So `2.3-unstable-…` feels a little misleading to me, as it would be prior to the release of 2.3.0, and we could conceivably use e.g. `2.3.0-unstable-…` to designate a commit from the rolling release branch *after* the release of 2.3.0. (Anyway, I dropped this from the PR.)
