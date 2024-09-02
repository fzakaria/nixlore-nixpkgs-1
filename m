From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leftwm: fix build, add maintainer
Date: Mon, 02 Sep 2024 18:10:57 +0000
Message-ID: <338992.rc1741165400@nixpkgs.nixlore.dev>
In-Reply-To: <338992.rc1741022321@nixpkgs.nixlore.dev>
References: <338992@nixpkgs.nixlore.dev> <338992.rc1741022321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338992#discussion_r1741165400
X-GitHub-Login: VuiMuich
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

In upstream the `time` crate is updated over a bunch of steps so the patch to fix the 1.80.0-issue fails to apply from the last release. The guys at Void Linux use `cargo update --package time@0.3.30 --precise 0.3.35` ([see](https://github.com/void-linux/void-packages/pull/51615)) and I thought the quickest way to do this here is apply it to a separate branch on my own fork. This all is obsolete with the next release, but this might be away a couple of weeks and we will look definitely to get the new version in for `24.11`.
