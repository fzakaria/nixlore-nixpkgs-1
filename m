From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 19:59:05 +0000
Message-ID: <373107.rc1922806581@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922806581
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -56,19 +59,43 @@ buildDotnetModule rec {
>      # Dependencies of nuget packages w/ native binaries
>      (lib.getLib stdenv.cc.cc)
>      fontconfig
> +
> +    # autoPatchcil
> +    glibc # libdl
> +    gtk3 # libglib-2.0.so.0 libgobject-2.0.so.0 libgtk-3.so.0 libgdk-3.so.0
> +    libGL # libGL.so.1

I'd rather we did this:

```patch
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 69aeb11e2bbd..b6bedeb8821f 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -4,15 +4,6 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  libX11,
-  libICE,
-  libSM,
-  libXi,
-  libXcursor,
-  libXext,
-  libXrandr,
-  fontconfig,
-  glew,
   makeDesktopItem,
   copyDesktopItems,
   icoutils,
@@ -52,25 +43,6 @@ buildDotnetModule rec {
       autoSignDarwinBinariesHook
     ];
 
-  buildInputs = [
-    # Dependencies of nuget packages w/ native binaries
-    (lib.getLib stdenv.cc.cc)
-    fontconfig
-  ];
-
-  runtimeDeps = [
-    # Avalonia UI
-    libX11
-    libICE
-    libSM
-    libXi
-    libXcursor
-    libXext
-    libXrandr
-    fontconfig
-    glew
-  ];
-
   postInstall =
     ''
       icotool --icon -x ILSpy/ILSpy.ico
```
