From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leftwm: fix build, add maintainer
Date: Mon, 02 Sep 2024 19:11:43 +0000
Message-ID: <338992.rc1741208929@nixpkgs.nixlore.dev>
In-Reply-To: <338992.rc1741022321@nixpkgs.nixlore.dev>
References: <338992@nixpkgs.nixlore.dev> <338992.rc1741022321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338992#discussion_r1741208929
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
> @@ -20,7 +21,22 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-wn5DurPWFwSUtc5naEL4lBSQpKWTJkugpN9mKx+Ed2Y=";
>    };
>  
> -  cargoHash = "sha256-TylRxdpAVuGtZ3Lm8je6FZ0JUwetBi6mOGRoT2M3Jyk=";
> +  cargoPatches = [
> +    # This pacth can be removed with the next version bump, it just updates the `time` crate
> +    (fetchpatch {
> +      url = "https://github.com/VuiMuich/leftwm/commit/9358bebb11df19f46d0813723959518498d812b2.patch";

It shouldn't be any quicker than including a diff file, and once it's committed, it's in the Nixpkgs history forever, and that's relevant if one day somebody has to e.g. do a bisect, or figure out how something worked in the past and then they find that now the URL is broken.
