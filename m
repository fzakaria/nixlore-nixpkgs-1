From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stayrtr: 0.5.1 -> 0.6.1
Date: Sun, 13 Oct 2024 15:36:20 +0000
Message-ID: <348291.patch.1a9c08fa99c2@nixpkgs.nixlore.dev>
In-Reply-To: <348291@nixpkgs.nixlore.dev>
References: <348291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348291/commits/1a9c08fa99c2d4131d8bc958ed44b923a202da63
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/stayrtr/default.nix  | 10 +++-------
 pkgs/servers/stayrtr/go.mod.patch | 30 ------------------------------
 2 files changed, 3 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/servers/stayrtr/go.mod.patch

diff --git a/pkgs/servers/stayrtr/default.nix b/pkgs/servers/stayrtr/default.nix
index a372f8ff7bb2..7ddb1a88d067 100644
--- a/pkgs/servers/stayrtr/default.nix
+++ b/pkgs/servers/stayrtr/default.nix
@@ -7,19 +7,15 @@
 
 buildGoModule rec {
   pname = "stayrtr";
-  version = "0.5.1";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "bgp";
     repo = "stayrtr";
     rev = "v${version}";
-    hash = "sha256-/KwL/SEnHquFhPcYXpvQs71W4K1BrbqTPakatTNF47Q=";
+    hash = "sha256-uNZe3g8hs9c0uXrkWSTA+e/gziOpWqx5oFIJ2ZPgEzU=";
   };
-  vendorHash = "sha256-ndMME9m3kbv/c1iKlU2Pn/YoiRQy7jfVQri3M+qhujk=";
-
-  patches = [
-    ./go.mod.patch
-  ];
+  vendorHash = "sha256-0PtQzwBhUoASUMnAAVZ4EIDmqIEaH0nct2ngyIkR+Qg=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/servers/stayrtr/go.mod.patch b/pkgs/servers/stayrtr/go.mod.patch
deleted file mode 100644
index 54c80cbb6b53..000000000000
--- a/pkgs/servers/stayrtr/go.mod.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 0116218..3e31f0e 100644
---- a/go.mod
-+++ b/go.mod
-@@ -1,6 +1,6 @@
- module github.com/bgp/stayrtr
- 
--go 1.16
-+go 1.17
- 
- require (
- 	github.com/google/go-cmp v0.5.6
-@@ -10,3 +10,17 @@ require (
- 	golang.org/x/crypto v0.6.0
- 	golang.org/x/sys v0.5.0
- )
-+
-+require (
-+	github.com/beorn7/perks v1.0.1 // indirect
-+	github.com/cespare/xxhash/v2 v2.1.1 // indirect
-+	github.com/davecgh/go-spew v1.1.1 // indirect
-+	github.com/golang/protobuf v1.4.3 // indirect
-+	github.com/matttproud/golang_protobuf_extensions v1.0.1 // indirect
-+	github.com/pmezard/go-difflib v1.0.0 // indirect
-+	github.com/prometheus/client_model v0.2.0 // indirect
-+	github.com/prometheus/common v0.26.0 // indirect
-+	github.com/prometheus/procfs v0.6.0 // indirect
-+	google.golang.org/protobuf v1.26.0-rc.1 // indirect
-+	gopkg.in/yaml.v2 v2.3.0 // indirect
-+)
