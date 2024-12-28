From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 10:04:00 +0000
Message-ID: <368726.rc1898884184@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898877778@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898877778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898884184
X-GitHub-Login: Atemu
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

In that case I'd prefer we only added this when darwin support is added and people actually care to configure this.
