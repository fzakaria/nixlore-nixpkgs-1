From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 09:44:31 +0000
Message-ID: <368726.rc1898882103@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898877778@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898877778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898882103
X-GitHub-Login: getchoo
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

I'd imagine some people do given how many options there are. It seems Mac-centric though with how many coretext options there are; so it'll hopefully be more useful when we unbreak Darwin
