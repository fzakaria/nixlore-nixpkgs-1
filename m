From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librespeed-cli: mark as broken on darwin
Date: Tue, 20 May 2025 06:36:57 +0000
Message-ID: <408956.patch.9f20548cc69a@nixpkgs.nixlore.dev>
In-Reply-To: <408956@nixpkgs.nixlore.dev>
References: <408956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408956/commits/9f20548cc69a448dc3c83e3aa50fd5fab8f9c728
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a1108763e04bf9fd84369425ee2886a013fec239)
---
 pkgs/by-name/li/librespeed-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librespeed-cli/package.nix b/pkgs/by-name/li/librespeed-cli/package.nix
index d06c44bbc0a2..893183bee5d8 100644
--- a/pkgs/by-name/li/librespeed-cli/package.nix
+++ b/pkgs/by-name/li/librespeed-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -27,5 +28,6 @@ buildGoModule rec {
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ fab ];
     mainProgram = "speedtest-cli";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
