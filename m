From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Wed, 26 Feb 2025 12:27:37 +0000
Message-ID: <384296.rc1971499124@nixpkgs.nixlore.dev>
In-Reply-To: <384296.rc1970855350@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev> <384296.rc1970855350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#discussion_r1971499124
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -1,128 +1,43 @@
> [...]
> +  };
> +in
> +(if stdenvNoCC.hostPlatform.isDarwin then x86_64-dmg else x86_64-appimage).overrideAttrs
> +  (oldAttrs: {
> +    passthru = (oldAttrs.passthru or { }) // {
> +      inherit x86_64-appimage x86_64-dmg;
> +    };
> +    meta = oldAttrs.meta // {

`license` reside in `oldAttrs.meta` which uses `metaCommon // { ... }`
I copied the system from caprine (hence the mainProgram leftover :sweat_smile:), if you have a better way it would be welcome

I also rebased the pr to keep it up to date
