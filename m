From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperwork: fix evaluation warning
Date: Mon, 20 Jan 2025 07:23:33 +0000
Message-ID: <375262.patch.1190bfa8cde9@nixpkgs.nixlore.dev>
In-Reply-To: <375262@nixpkgs.nixlore.dev>
References: <375262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375262/commits/1190bfa8cde9493a7dbba7a69dda96d692ab58ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69ace4daab664f6d9d48868c08aee8cd654d58f3)
---
 pkgs/applications/office/paperwork/src.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paperwork/src.nix b/pkgs/applications/office/paperwork/src.nix
index 7038309799e8..84bd20231599 100644
--- a/pkgs/applications/office/paperwork/src.nix
+++ b/pkgs/applications/office/paperwork/src.nix
@@ -2,12 +2,13 @@
   fetchFromGitLab,
   srcOnly,
   fetchpatch,
+  stdenv,
 }:
 rec {
   version = "2.2.5";
   src = srcOnly {
     pname = "paperwork-patched-src";
-    inherit version;
+    inherit version stdenv;
     src = fetchFromGitLab {
       domain = "gitlab.gnome.org";
       repo = "paperwork";
