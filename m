From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gstreamer: disable Rust if unavailable
Date: Tue, 03 Sep 2024 14:32:16 +0000
Message-ID: <338999.rc1742180520@nixpkgs.nixlore.dev>
In-Reply-To: <338999.patch.28adcaa9b9e7@nixpkgs.nixlore.dev>
References: <338999@nixpkgs.nixlore.dev> <338999.patch.28adcaa9b9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338999#discussion_r1742180520
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -15,8 +15,11 @@
> [...]
>  , Cocoa
>  , CoreServices
> -, rustc
>  , testers
> +, rustc
> +, withRust ?
> +    lib.any (lib.meta.platformMatch stdenv.hostPlatform) rustc.targetPlatforms &&
> +    lib.all (p: !lib.meta.platformMatch stdenv.hostPlatform p) rustc.badTargetPlatforms

(Similarly confused as my other comment.)
