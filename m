From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Tue, 25 Feb 2025 03:24:44 +0000
Message-ID: <384296.rc1968782526@nixpkgs.nixlore.dev>
In-Reply-To: <384296.patch.39a54582d3bf@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev> <384296.patch.39a54582d3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#discussion_r1968782526
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -1,128 +1,43 @@
> [...]
> +(if stdenvNoCC.hostPlatform.isDarwin then x86_64-dmg else x86_64-appimage).overrideAttrs
> +  (oldAttrs: {
> +    passthru = (oldAttrs.passthru or { }) // {
> +      inherit x86_64-appimage x86_64-dmg;
> +    };
> +    meta = oldAttrs.meta // {
> +      platforms = x86_64-appimage.meta.platforms ++ x86_64-dmg.meta.platforms;
> +      mainProgram = "caprine";

caprine?!
