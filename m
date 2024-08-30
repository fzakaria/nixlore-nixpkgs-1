From: "jose.vazquez" <jose.vazquez@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-controller-tools: 0.14.0 -> 0.16.1
Date: Fri, 30 Aug 2024 15:32:23 +0000
Message-ID: <338425.patch.abafc3b3cf9b@nixpkgs.nixlore.dev>
In-Reply-To: <338425@nixpkgs.nixlore.dev>
References: <338425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338425/commits/abafc3b3cf9b6422a8e583932b6398ddfa8d21e2
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/kubernetes-controller-tools/default.nix   | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/kubernetes-controller-tools/default.nix b/pkgs/development/tools/kubernetes-controller-tools/default.nix
index 9ec00d359061..3ba0b0ced416 100644
--- a/pkgs/development/tools/kubernetes-controller-tools/default.nix
+++ b/pkgs/development/tools/kubernetes-controller-tools/default.nix
@@ -2,25 +2,18 @@
 
 buildGoModule rec {
   pname = "controller-tools";
-  version = "0.14.0";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-G0jBQ12cpjfWGhXYppV9dB2n68bExi6ME9QbxXsUWvw=";
+    sha256 = "sha256-BPadZ9FVWnE/5OVYRyGZVGQQ4B3Is+HhUWcf3ZVS7jM=";
   };
 
   patches = [ ./version.patch ];
 
-  postPatch = ''
-    # fix wrong go line which go mod tidy complains about
-    # https://github.com/kubernetes-sigs/controller-tools/pull/881
-    substituteInPlace go.mod \
-      --replace-fail "go 1.20" "go 1.21"
-  '';
-
-  vendorHash = "sha256-8XSMg/MII+HlsFuaOC6CK/jYiBXfeRZmLT7sW/ZN3Ts=";
+  vendorHash = "sha256-3p9K08WMqDRHHa9116//3lFeaMtRaipD4LyisaKWV7I=";
 
   ldflags = [
     "-s"
