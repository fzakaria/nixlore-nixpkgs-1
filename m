From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] flutter: Allow adding additional Dart VM options when launching CLI
Date: Sun, 22 Oct 2023 18:48:44 +0000
Message-ID: <262789.patch.b63ffdda8644@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/b63ffdda864476ad240359cb8a708dfcd50e399a
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 6d011b6f45f9..83011ba1a8e4 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -75,9 +75,9 @@ let
         # Replace them with simple links and wrappers.
         rm "$out/bin"/{dart,flutter}
         ln -s "$out/bin/cache/dart-sdk/bin/dart" "$out/bin/dart"
-        makeWrapper "$out/bin/dart" "$out/bin/flutter" \
+        makeShellWrapper "$out/bin/dart" "$out/bin/flutter" \
           --set-default FLUTTER_ROOT "$out" \
-          --add-flags "--disable-dart-dev $out/bin/cache/flutter_tools.snapshot"
+          --add-flags "--disable-dart-dev \$NIX_FLUTTER_TOOLS_VM_OPTIONS $out/bin/cache/flutter_tools.snapshot"
 
         runHook postInstall
       '';
