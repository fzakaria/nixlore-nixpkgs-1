From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: remove android cruft
Date: Tue, 13 May 2025 06:48:59 +0000
Message-ID: <406682.rc2086048573@nixpkgs.nixlore.dev>
In-Reply-To: <406682.patch.9d3c069cbda4@nixpkgs.nixlore.dev>
References: <406682@nixpkgs.nixlore.dev> <406682.patch.9d3c069cbda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406682#discussion_r2086048573
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -352,21 +352,9 @@ let
> [...]
> -              throw "For android `ndkVer` has been renamed to `androidNdkVersion`"
> -            else if (args ? androidSdkVersion) then
> -              args.androidNdkVersion
> -            else
> -              null;
> +          # Handle Android SDK and NDK versions.
> +          androidSdkVersion = args.androidSdkVersion or null;
> +          androidNdkVersion = args.androidNdkVersion or null;

These are used in lib/systems/examples.nix
