From: "raphiz" <raphiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Thu, 30 May 2024 06:07:20 +0000
Message-ID: <277721.rc1619994657@nixpkgs.nixlore.dev>
In-Reply-To: <277721.patch.bd244e7a4c39@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev> <277721.patch.bd244e7a4c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#discussion_r1619994657
X-GitHub-Login: raphiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -87,16 +102,13 @@ rec {
> [...]
> -            --set-rpath "${stdenv.cc.cc.lib}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ncurses5 ncurses6 ]}" \
> -            net/rubygrapefruit/platform/linux-${arch}$variant/libnative-platform*.so
> -          jar cf native-platform-linux-${arch}$variant-${nativeVersion}.jar .
> -          mv native-platform-linux-${arch}$variant-${nativeVersion}.jar $out/lib/gradle/lib/
> -          popd
> +          autoPatchelfInJar \
> +            $out/lib/gradle/lib/native-platform-linux-${arch}$variant-''${nativeVersion}.jar \
> +            "${stdenv.cc.cc.lib}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ncurses5 ncurses6 ]}"

I don't know too much about elf patching - but this looks reasonable to me🤷
