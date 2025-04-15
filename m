From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandcamp-collection-downloader: init at 0-unstable-2024-10-29 (fe8a98d9)
Date: Tue, 15 Apr 2025 04:43:31 +0000
Message-ID: <398719.rc2043575196@nixpkgs.nixlore.dev>
In-Reply-To: <398719.patch.194b153c033e@nixpkgs.nixlore.dev>
References: <398719@nixpkgs.nixlore.dev> <398719.patch.194b153c033e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398719#discussion_r2043575196
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-collection-downloader/package.nix b/pkgs/by-name/ba/bandcamp-collection-downloader/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  gradleBuildTask = "fatjar";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/java/bandcamp-collection-downloader

Is the jar supposed to be a library? If it's only for internal use, put it in `$out/share`: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/java.section.md?plain=1#L42-L60
