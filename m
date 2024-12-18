From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aw-qt: build requires setuptools
Date: Wed, 18 Dec 2024 15:54:04 +0000
Message-ID: <366205.patch.4ca93a317ffe@nixpkgs.nixlore.dev>
In-Reply-To: <366205@nixpkgs.nixlore.dev>
References: <366205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366205/commits/4ca93a317ffeaff7fef6810170907545a0985ba1
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without *setuptools* provided the build will fail on both *x86_64-linux* and *aarch64-linux*.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/applications/office/activitywatch/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index 16cc048d3944..9e9d0bdcfacd 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -97,7 +97,10 @@ rec {
     src = "${sources}/aw-qt";
 
     pyproject = true;
-    build-system = [ python3Packages.poetry-core ];
+    build-system = with python3Packages; [
+      poetry-core
+      setuptools
+    ];
 
     dependencies = with python3Packages; [
       aw-core
