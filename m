From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint-tod: fix build failure
Date: Fri, 14 Mar 2025 02:26:14 +0000
Message-ID: <389711.patch.9f9f51f10007@nixpkgs.nixlore.dev>
In-Reply-To: <389711@nixpkgs.nixlore.dev>
References: <389711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389711/commits/9f9f51f10007131b1d7c94a2072264b0c1e0f52d
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfprint-tod/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libfprint-tod/package.nix b/pkgs/by-name/li/libfprint-tod/package.nix
index 30f2b91864d7..84a9a3ea8869 100644
--- a/pkgs/by-name/li/libfprint-tod/package.nix
+++ b/pkgs/by-name/li/libfprint-tod/package.nix
@@ -2,6 +2,7 @@
   lib,
   libfprint,
   fetchFromGitLab,
+  nss,
 }:
 
 # for the curious, "tod" means "Touch OEM Drivers" meaning it can load
@@ -10,6 +11,7 @@ libfprint.overrideAttrs (
   {
     postPatch ? "",
     mesonFlags ? [ ],
+    buildInputs ? [ ],
     ...
   }:
   let
@@ -27,6 +29,8 @@ libfprint.overrideAttrs (
       sha256 = "0cj7iy5799pchyzqqncpkhibkq012g3bdpn18pfb19nm43svhn4j";
     };
 
+    buildInputs = buildInputs ++ [ nss ];
+
     mesonFlags = [
       # Include virtual drivers for fprintd tests
       "-Ddrivers=all"
