From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Thu, 14 Mar 2024 18:36:38 +0000
Message-ID: <295691.rc1525339014@nixpkgs.nixlore.dev>
In-Reply-To: <295691.rc1523833112@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.rc1523833112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1525339014
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -3,17 +3,25 @@
> [...]
>      repo = "jellyfin-ffmpeg";
>      rev = "v${version}";
>      hash = "sha256-UINiXO61nB/AL0HJJy7G7emujakk/mQv81aUioyJz0Y=";
>    };
>  
> +  # Enabled despite the lower ABI
> +  withHarfbuzz = true;
> +  withAribcaption = true;

Did some greping through the jellyfin-ffmpeg source code, but did not find any reference to aribcaption and the only reference I found to harfbuzz was a script downloading and compiling it.

  Result of  `grep -ri harfbuzz`:

- builder/scripts.d/45-harfbuzz.sh:SCRIPT_REPO="https://github.com/harfbuzz/harfbuzz.git"
- builder/scripts.d/45-harfbuzz.sh:    git-mini-clone "$SCRIPT_REPO" "$SCRIPT_COMMIT" harfbuzz
- builder/scripts.d/45-harfbuzz.sh:    cd harfbuzz
- docker-build-win64.sh:# HARFBUZZ
- docker-build-win64.sh:git clone --depth=1 https://github.com/harfbuzz/harfbuzz.git
- docker-build-win64.sh:pushd harfbuzz
