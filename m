From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 29 Jan 2025 14:20:17 +0000
Message-ID: <373107.c2621789867@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2621789867
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are your apprehensions regarding it? Why would you say it's not a great example?

It's way more verbose.  Transitive dependencies could require changes to be made in an update.

Keep in mind that the package should work with this change:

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

If I was the maintainer, I wouldn't want this extra burden.  At least not without a clear benefit.
