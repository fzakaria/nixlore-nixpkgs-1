From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aacgain: downgrade faad2
Date: Thu, 14 Dec 2023 14:47:00 +0000
Message-ID: <274239.patch.07e869b23768@nixpkgs.nixlore.dev>
In-Reply-To: <274239@nixpkgs.nixlore.dev>
References: <274239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274239/commits/07e869b237689a7bd47617443f59ae62171e587e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/aacgain/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
index 4d45de86f3a1..822876f85d00 100644
--- a/pkgs/applications/audio/aacgain/default.nix
+++ b/pkgs/applications/audio/aacgain/default.nix
@@ -5,10 +5,17 @@
 , autoconf
 , automake
 , libtool
-, faad2
 , mp4v2
 }:
 
+let
+  faad2.src = fetchFromGitHub {
+    owner = "knik0";
+    repo = "faad2";
+    rev = "2.10.1";
+    hash = "sha256-k7y12OwCn3YkNZY9Ov5Y9EQtlrZh6oFUzM27JDR960w=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "aacgain";
   version = "2.0.0";
