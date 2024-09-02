From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leftwm: fix build, add maintainer
Date: Mon, 02 Sep 2024 14:47:42 +0000
Message-ID: <338992.rc1741022321@nixpkgs.nixlore.dev>
In-Reply-To: <338992.patch.5c75ca50d4d4@nixpkgs.nixlore.dev>
References: <338992@nixpkgs.nixlore.dev> <338992.patch.5c75ca50d4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338992#discussion_r1741022321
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

Does the [upstream fix](https://github.com/leftwm/leftwm/commit/7e7fcab2c141bac303b70b33a5890ec8b0666f74) not apply?

If not:

If the branch this commit is on is ever rebased or deleted, GitHub will GC this commit and the URL will stop working, so it's better to include the patch file in Nixpkgs for fixes that aren't upstream.
