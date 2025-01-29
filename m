From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 29 Jan 2025 14:38:41 +0000
Message-ID: <373107.c2621837617@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2621837617
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What are your apprehensions regarding it? Why would you say it's not a great example?
> 
> It's way more verbose. Transitive dependencies could require changes to be made in an update.

Yes, since the transitive dependencies aren't packaged in nixpkgs that's how things work in nixpkgs.

Just look at native programs (or even Java programs) that have transitive dependencies packaged together with them and it'll be exactly the same, `autoPatchelfHook` modifying transitive dependencies and all.

> Keep in mind that the package should work with this change:
> [...]

Totally disagree, there's no mention at all of an avalonia package which would be the build/patching for avalonia to work in nixpkgs.
Things don't just magically work in nixpkgs, they need to be patched.

A better example would be (and then avalonia would be gone from `deps.json`):

```diff
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 69aeb11e2bbd..b6bedeb8821f 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -4,15 +4,6 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
+  dotnetPackages,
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
 
   buildInputs = [
+    dotnetPackages.avalonia
-    # Dependencies of nuget packages w/ native binaries
-    (lib.getLib stdenv.cc.cc)
-    fontconfig
   ];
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

But we aren't there yet so this is needed.

> If I was the maintainer, I wouldn't want this extra burden. At least not without a clear benefit.

The maintainer hasn't voiced against it so I don't see any problems.
