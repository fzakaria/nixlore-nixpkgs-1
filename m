From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 11
Date: Wed, 28 Aug 2024 00:50:31 +0000
Message-ID: <337703.rc1733730950@nixpkgs.nixlore.dev>
In-Reply-To: <337703.patch.4bc0221d6023@nixpkgs.nixlore.dev>
References: <337703@nixpkgs.nixlore.dev> <337703.patch.4bc0221d6023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337703#discussion_r1733730950
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -1,158 +1,295 @@
> [...]
> +      meson subprojects packagefiles --apply avisynth
> +      meson subprojects packagefiles --apply vapoursynth
> +      meson subprojects packagefiles --apply ffms2
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      cp -r --no-preserve=mode ${wxWidgets} subprojects/wxWidgets
> +      meson subprojects packagefiles --apply wxWidgets
> +      substituteInPlace subprojects/wxWidgets/configure --replace \

substituteInPlace should be in postPatch
