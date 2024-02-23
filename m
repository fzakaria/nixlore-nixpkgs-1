From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiowaveform: Build with C++14.
Date: Fri, 23 Feb 2024 12:57:59 +0000
Message-ID: <290885.patch.d2b3e40f92eb@nixpkgs.nixlore.dev>
In-Reply-To: <290885@nixpkgs.nixlore.dev>
References: <290885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290885/commits/d2b3e40f92ebb8a1039aabd6beb9b662a1bafd0a
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/audiowaveform/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/audio/audiowaveform/default.nix b/pkgs/tools/audio/audiowaveform/default.nix
index 8f194df4d936..a435ede2e5cc 100644
--- a/pkgs/tools/audio/audiowaveform/default.nix
+++ b/pkgs/tools/audio/audiowaveform/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-FcQq0xWs3jH2MfhFQ5r5Vaz8B3akBHBSg8Z/k9An/Wg=";
   };
 
+  cmakeFlags = [
+    # gtest no longer supports C++11.
+    "-DCMAKE_CXX_STANDARD=14"
+  ];
+
   nativeBuildInputs = [ cmake gtest ];
 
   buildInputs = [ boost gd libsndfile libmad libid3tag ];
