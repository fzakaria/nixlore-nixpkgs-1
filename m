From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Fri, 20 Jun 2025 19:16:53 +0000
Message-ID: <417378.rc2159546569@nixpkgs.nixlore.dev>
In-Reply-To: <417378.patch.b08e5d1b4b45@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.patch.b08e5d1b4b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2159546569
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
> @@ -31,6 +32,12 @@ buildPythonPackage rec {
>        libespeak = "${lib.getLib espeak-ng}/lib/libespeak-ng${stdenv.hostPlatform.extensions.sharedLibrary}";
>        # FIXME package festival
>      })
> +    # This patch is needed for python3Packages.misaki. See https://github.com/thewh1teagle/espeakng-loader?tab=readme-ov-file#usage-with-phonemizer.
> +    (fetchpatch2 {
> +      name = "pr191-add-option-to-use-custom-espeak-data-path.patch";
> +      url = "https://github.com/bootphon/phonemizer/commit/cc1db4bfaf688fdfb8275fd83d218f06411455e6.patch";

Append ?full_index=1.  The hash will also need to change.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

> GitHub supports appending ?full_index=1 to the URL
