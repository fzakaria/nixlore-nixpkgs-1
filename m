From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fido2-manage: add `updateScript`
Date: Thu, 26 Jun 2025 11:46:22 +0000
Message-ID: <420213.patch.f1a51fd601a9@nixpkgs.nixlore.dev>
In-Reply-To: <420213@nixpkgs.nixlore.dev>
References: <420213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420213/commits/f1a51fd601a95120643b693af0231e010e7de830
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-manage/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index d0a8c2e7de77..f83f11ac2117 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
   fetchurl,
   pkg-config,
   cmake,
@@ -38,6 +39,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-olkEUHJ350FIMUlWG37wqSfO2wyYni4CYspwa4lAO5w=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   icon = fetchurl {
     url = "https://token2.net/img/icon/logo-white.png";
     hash = "sha256-UpxRzn24v1vigMFlofVU+YOzKrkxCu2Pk5iktqFgNO8=";
