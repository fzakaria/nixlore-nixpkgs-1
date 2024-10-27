From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minidsp: 0.1.9 -> 0.1.12
Date: Sun, 27 Oct 2024 23:54:53 +0000
Message-ID: <351780.patch.5ecf2874c17b@nixpkgs.nixlore.dev>
In-Reply-To: <351780@nixpkgs.nixlore.dev>
References: <351780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351780/commits/5ecf2874c17b66de6f9cab7f2ee135b4455749f3
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/minidsp/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/minidsp/default.nix b/pkgs/applications/audio/minidsp/default.nix
index 6691d3e9507e..f6affaeefc3a 100644
--- a/pkgs/applications/audio/minidsp/default.nix
+++ b/pkgs/applications/audio/minidsp/default.nix
@@ -10,17 +10,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "minidsp";
-  version = "0.1.9";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "mrene";
     repo = "minidsp-rs";
-    # v0.1.9 tag is out of date, cargo lock fixed in next commit on main
-    rev = "b03a95a05917f20b9c3153c03e4e99dd943d9f6f";
-    hash = "sha256-uZBrX3VCCpr7AY82PgR596mncL5wWDK7bpx2m/jCJBE=";
+    rev = "v${version}";
+    hash = "sha256-8bKP9/byVRKj1P1MP3ZVg8yw0WaNB0BcqarCti7B8CA=";
   };
 
-  cargoHash = "sha256-0PyojyimxnwEtHA98Npf4eHvycjuXdPrrIFilVuEnQk=";
+  cargoHash = "sha256-GUrYEFpTo83lKuDyENaVN3VhnZ2Y/igtsbEY7kNa1os=";
 
   cargoBuildFlags = ["-p minidsp -p minidsp-daemon"];
 
