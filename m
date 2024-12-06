From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Fri, 06 Dec 2024 10:21:55 +0000
Message-ID: <360031.rc1872997925@nixpkgs.nixlore.dev>
In-Reply-To: <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1872997925
X-GitHub-Login: SuperSandro2000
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

We should really use substituteInPlace here if no regex's are used to not when those no longer match.
