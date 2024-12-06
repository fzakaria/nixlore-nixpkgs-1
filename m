From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Fri, 06 Dec 2024 11:30:26 +0000
Message-ID: <360031.rc1873117015@nixpkgs.nixlore.dev>
In-Reply-To: <360031.rc1872997925@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.rc1872997925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1873117015
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -226,6 +241,9 @@ stdenvNoCC.mkDerivation rec {
>      sed \
>        -e 's|BROKEN_PLUGINS_HERE|${./brokenPlugins.json}|' \
>        -i platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt
> +    sed \
> +      -e 's|XPLAT_LAUNCHER_PREBUILT_PATH_HERE|${xplat-launcher}|' \

All of `sed`s are replaced with `substituteInPlace`.
