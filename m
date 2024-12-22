From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ekam: pin capnproto src
Date: Sun, 22 Dec 2024 01:17:30 +0000
Message-ID: <367257.patch.acc055e09f49@nixpkgs.nixlore.dev>
In-Reply-To: <367257@nixpkgs.nixlore.dev>
References: <367257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367257/commits/acc055e09f4901d2694d863d1390a4d3f7b10f7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/ekam/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ek/ekam/package.nix b/pkgs/by-name/ek/ekam/package.nix
index cb3f44a210ad..1de11de315c7 100644
--- a/pkgs/by-name/ek/ekam/package.nix
+++ b/pkgs/by-name/ek/ekam/package.nix
@@ -2,9 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  capnproto,
 }:
 
+let
+  capnproto.src = fetchFromGitHub {
+    owner = "capnproto";
+    repo = "capnproto";
+    tag = "v1.0.2";
+    hash = "sha256-LVdkqVBTeh8JZ1McdVNtRcnFVwEJRNjt0JV2l7RkuO8=";
+  };
+in
 stdenv.mkDerivation {
   pname = "ekam";
   version = "unstable-2021-09-18";
