From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ventoy: fix defaultGuiType option
Date: Mon, 11 Nov 2024 12:49:32 +0000
Message-ID: <355196.patch.45f9734009c5@nixpkgs.nixlore.dev>
In-Reply-To: <355196@nixpkgs.nixlore.dev>
References: <355196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355196/commits/45f9734009c57300708d9ce3e3acd0a8f965383c
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/ventoy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/ventoy/package.nix b/pkgs/by-name/ve/ventoy/package.nix
index b13902fc80c1..a4794f534e11 100644
--- a/pkgs/by-name/ve/ventoy/package.nix
+++ b/pkgs/by-name/ve/ventoy/package.nix
@@ -28,8 +28,8 @@
 , withXfs ? false
 , withExt4 ? false
 , withNtfs ? false
-, withGtk3 ? false
-, withQt5 ? false
+, withGtk3 ? defaultGuiType == "gtk3"
+, withQt5 ? defaultGuiType == "qt5"
 , libsForQt5
 }:
 
