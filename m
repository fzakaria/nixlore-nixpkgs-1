From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] refactor package.nix structure
Date: Sat, 14 Jun 2025 02:01:26 +0000
Message-ID: <416571.patch.755251f687d0@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/755251f687d05c540ad98b3882410d220c455a7b
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxy-ns/package.nix | 57 +++++++++++++---------------
 1 file changed, 27 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index 3eb51d54ff77..21810b5afbd0 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -5,34 +5,31 @@
   nix-update-script,
   lib,
 }:
-let
-  proxyns = buildGoModule rec {
-    name = "proxy-ns";
-    version = "2.2.3";
-    vendorHash = null;
-    src = fetchFromGitHub {
-      owner = "OkamiW";
-      repo = name;
-      rev = "v${version}";
-      hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
-    };
-    ldflags = [
-      "-s"
-      "-w"
-    ];
-    GOFLAGS = [
-      "-buildvcs=false"
-      #"-trimpath" added by default by buildGoModule
-    ];
-    env.CGO_ENABLED = 0;
-    passthru.updateScript = nix-update-script { };
-    meta = {
-      description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
-      mainProgram = "proxy-ns";
-      homepage = "https://github.com/OkamiW/proxy-ns";
-      license = with lib.licenses; [ gpl3Plus ];
-      maintainers = with lib.maintainers; [ deng232 ];
-    };
+buildGoModule rec {
+  name = "proxy-ns";
+  version = "2.2.3";
+  vendorHash = null;
+  src = fetchFromGitHub {
+    owner = "OkamiW";
+    repo = name;
+    rev = "v${version}";
+    hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
   };
-in
-proxyns
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+  GOFLAGS = [
+    "-buildvcs=false"
+    #"-trimpath" added by default by buildGoModule
+  ];
+  env.CGO_ENABLED = 0;
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
+    mainProgram = "proxy-ns";
+    homepage = "https://github.com/OkamiW/proxy-ns";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ deng232 ];
+  };
+}
