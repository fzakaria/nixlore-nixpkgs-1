From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmlxx: code predates c++17, use -std=c++11; fix darwin
Date: Sun, 26 Nov 2023 20:09:04 +0000
Message-ID: <270249.patch.89d26b9e2240@nixpkgs.nixlore.dev>
In-Reply-To: <270249@nixpkgs.nixlore.dev>
References: <270249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270249/commits/89d26b9e2240cfa19f3842b9b9679b0285a190c5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

code from is from 2015
https://download.gnome.org/sources/libxml++/2.40/

(cherry picked from commit 3f13584af6c4074846807fba426bf82f80f47a06)
---
 pkgs/development/libraries/libxmlxx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
index 717ef7c70bde..9ec4090f60f0 100644
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ b/pkgs/development/libraries/libxmlxx/default.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "1sb3akryklvh2v6m6dihdnbpf1lkx441v972q9hlz1sq6bfspm2a";
   };
 
+  configureFlags = [
+    # remove if library is updated
+    "CXXFLAGS=-std=c++11"
+  ];
+
   outputs = [ "out" "devdoc" ];
 
   nativeBuildInputs = [ pkg-config perl ];
