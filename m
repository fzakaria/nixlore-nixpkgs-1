From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuze: mark insecure
Date: Sat, 23 Nov 2024 04:42:11 +0000
Message-ID: <358314.patch.cd7e10c127ab@nixpkgs.nixlore.dev>
In-Reply-To: <358314@nixpkgs.nixlore.dev>
References: <358314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358314/commits/cd7e10c127ab5998b1d8b398a611fea26ab0c692
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2018-13417
---
 pkgs/applications/networking/p2p/vuze/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/p2p/vuze/default.nix b/pkgs/applications/networking/p2p/vuze/default.nix
index 6dc00cba9ee0..5e679afc801c 100644
--- a/pkgs/applications/networking/p2p/vuze/default.nix
+++ b/pkgs/applications/networking/p2p/vuze/default.nix
@@ -26,5 +26,8 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = platforms.all;
     maintainers = with maintainers; [ ];
+    knownVulnerabilities = [
+      "CVE-2018-13417"
+    ];
   };
 }
