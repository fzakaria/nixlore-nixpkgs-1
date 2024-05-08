From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Wed, 08 May 2024 08:00:30 +0000
Message-ID: <298097.rc1593572722@nixpkgs.nixlore.dev>
In-Reply-To: <298097.patch.3f878c71e15b@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev> <298097.patch.3f878c71e15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#discussion_r1593572722
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -124,11 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (fetchpatch {
> -      url = "https://gitlab.com/qemu-project/qemu/-/commit/99eb313ddbbcf73c1adcdadceba1423b691c6d05.diff";
> -      sha256 = "sha256-gTRf9XENAfbFB3asYCXnw4OV4Af6VE1W56K2xpYDhgM=";
> -      revert = true;
> -    })
> +    ./revert-ui-cocoa-use-the-standard-about-panel.patch
> +    # Safe area insets require macOS 11+
> +    ./revert-ui-cocoa-use-safe-area-insets.patch

@wegank This naming makes it sound like we're reverting a whole commit, but it's actually just a small part of [`91aa508d027`](https://gitlab.com/qemu-project/qemu/-/commit/91aa508d027).  Could we name it something without "revert", maybe?
