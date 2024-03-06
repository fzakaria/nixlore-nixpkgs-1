From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halloy: run under wayland, if available
Date: Wed, 06 Mar 2024 19:13:14 +0000
Message-ID: <289013.c1981599251@nixpkgs.nixlore.dev>
In-Reply-To: <289013@nixpkgs.nixlore.dev>
References: <289013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289013#issuecomment-1981599251
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to report that the changes in this PR build and halloy runs on aarch64-darwin when the following patch is applied (adds the Cocoa framework to the darwin buildInputs and includes some clean-up, which you may disagree with :)

```patch
diff --git a/pkgs/applications/networking/irc/halloy/default.nix b/pkgs/applications/networking/irc/halloy/default.nix
index 2231a7bfb396..dfe638bd1f45 100644
--- a/pkgs/applications/networking/irc/halloy/default.nix
+++ b/pkgs/applications/networking/irc/halloy/default.nix
@@ -45,15 +45,16 @@ rustPlatform.buildRustPackage rec {
     xorg.libXcursor
     xorg.libXi
     xorg.libXrandr
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.AppKit
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.CoreGraphics
-    darwin.apple_sdk.frameworks.Foundation
-    darwin.apple_sdk.frameworks.Metal
-    darwin.apple_sdk.frameworks.QuartzCore
-    darwin.apple_sdk.frameworks.Security
-  ] ++ lib.optionals stdenv.isLinux [
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+    AppKit
+    CoreFoundation
+    CoreGraphics
+    Foundation
+    Metal
+    QuartzCore
+    Security
+  ]) ++ lib.optionals stdenv.isLinux [
     wayland
   ];
```

No, @a-kenji, the current `halloy` on `master` does not build on darwin. Are you onboard with adding Cocoa to the build inputs in this PR?
