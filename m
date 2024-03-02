From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mediathekview: Add desktop file and add JVM options
Date: Sat, 02 Mar 2024 09:09:22 +0000
Message-ID: <278357.rc1509925810@nixpkgs.nixlore.dev>
In-Reply-To: <278357.rc1508296793@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev> <278357.rc1508296793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357#discussion_r1509925810
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -14,6 +14,16 @@ stdenv.mkDerivation rec {
> [...]
>      libraryPath = lib.strings.makeLibraryPath [ libglvnd libnotify ];
> +    jvmArgList = [
> +      "-XX:+UseShenandoahGC"
> +      "-XX:ShenandoahGCHeuristics=compact"
> +      "-XX:MaxRAMPercentage=50.0"
> +      "-XX:+UseStringDeduplication"
> +      "--add-opens=java.desktop/sun.awt.X11=ALL-UNNAMED"
> +      "-Dfile.encoding=UTF-8"

Done.
