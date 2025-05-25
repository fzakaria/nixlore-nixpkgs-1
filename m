From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] high-tide: 0-unstable-2025-05-01 -> 0.1.5
Date: Sun, 25 May 2025 23:34:57 +0000
Message-ID: <410827.c2908157349@nixpkgs.nixlore.dev>
In-Reply-To: <410827@nixpkgs.nixlore.dev>
References: <410827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410827#issuecomment-2908157349
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   lib,
>   python313Packages,
>   fetchFromGitHub,
>   wrapGAppsHook4,
>   meson,
>   ninja,
>   pkg-config,
>   blueprint-compiler,
>   desktop-file-utils,
>   libadwaita,
>   gst_all_1,
>   libsecret,
>   libportal,
>   nix-update-script,
> }:
> 
> python313Packages.buildPythonApplication {
>   pname = "high-tide";
>   version = "0-unstable-2025-05-25";
>   pyproject = false;
> 
>   src = fetchFromGitHub {
>     owner = "Nokse22";
>     repo = "high-tide";
>     rev = "89d22a8a1c4b9356a371a94add0103f515d29a41";
>     hash = "sha256-Lz4yUsau35NmAC3U+jEPXsQ0tuX7KCZKEZ0mwr/pkrw=";
>   };
> 
>   nativeBuildInputs = [
>     wrapGAppsHook4
>     meson
>     ninja
>     pkg-config
>     blueprint-compiler
>     desktop-file-utils
>   ];
> 
>   buildInputs =
>     [
>       libadwaita
>       libportal
>     ]
>     ++ (with gst_all_1; [
>       gstreamer
>       gst-plugins-base
>       gst-plugins-good
>       gst-plugins-ugly
>       gst-plugins-bad
>       libsecret
>     ]);
> 
>   dependencies = with python313Packages; [
>     pygobject3
>     tidalapi
>     requests
>     mpd2
>   ];
> 
>   dontWrapGApps = true;
> 
>   makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
> 
>   passthru.updateScript = nix-update-script { };
> 
>   meta = {
>     description = "Libadwaita TIDAL client for Linux";
>     homepage = "https://github.com/Nokse22/high-tide";
>     license = with lib.licenses; [ gpl3Plus ];
>     mainProgram = "high-tide";
>     maintainers = with lib.maintainers; [
>       nyabinary
>       griffi-gh
>     ];
>     platforms = lib.platforms.linux;
>   };
> }
> ```
> 
> Oh I was working on my update myself, can you copy this n push it then I'll approve it :3 (switches to python313 and adds a update script also updayes mainProgram)

Oh whoops ^^", will give it a quick build test and then push it :)
