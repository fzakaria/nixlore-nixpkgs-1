From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 15:53:54 +0000
Message-ID: <368726.rc1898945283@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898877778@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898877778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898945283
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,226 @@
> [...]
> +# TODO: Support `web_canvas` for WASM?
> +assert lib.assertOneOf "fontBackend" fontBackend [
> +  "coretext"
> +  "coretext_freetype"
> +  "coretext_harfbuzz"
> +  "coretext_noshape"
> +  "fontconfig_freetype"
> +  "freetype"

Even when Darwin support is added, Ghostty will automatically detect the correct backends to use. Allowing the user to customize this will only result in broken packages and a lot of bug reports. Any choice that doesn't match what Ghostty autodetects is going to be broken. None of them are tested by Ghostty and are only occasionally used during development.
