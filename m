From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Fri, 30 May 2025 11:48:46 +0000
Message-ID: <384691.rc2115784431@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2115784431
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -97,58 +109,94 @@ let
> [...]
> -      postFixup = ''
> +      patches = [
> +        ./disable-overlay-build.patch
> +        ./fix-plugin-copy.patch
> +        # Can be removed before the next update of Mumble, as that fix was upstreamed
> +        # fix version display in MacOS Finder
> +        (fetchpatch {
> +          url = "https://github.com/mumble-voip/mumble/pull/6742.patch";

Please fetch https://github.com/mumble-voip/mumble/commit/fbd21bd422367bed19f801bf278562f567cbb8b7 instead
