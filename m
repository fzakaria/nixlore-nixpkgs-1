From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Sat, 21 Jun 2025 05:34:23 +0000
Message-ID: <417378.rc2159877681@nixpkgs.nixlore.dev>
In-Reply-To: <417378.rc2159815769@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.rc2159815769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2159877681
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
> @@ -31,6 +32,12 @@ buildPythonPackage rec {
>        libespeak = "${lib.getLib espeak-ng}/lib/libespeak-ng${stdenv.hostPlatform.extensions.sharedLibrary}";
>        # FIXME package festival
>      })
> +    # This patch is needed for python3Packages.misaki. See https://github.com/thewh1teagle/espeakng-loader?tab=readme-ov-file#usage-with-phonemizer.

phonemizer-fork is not currently packaged in nixpkgs and I figured that it would be preferable to avoid the duplication and just patch the existing library instead.

Agreed on linking, I've added that in the comment.
