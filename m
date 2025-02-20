From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {postgresql*,libpq}: replace rev with tag
Date: Thu, 20 Feb 2025 17:56:39 +0000
Message-ID: <383713.patch.4579b6bc198f@nixpkgs.nixlore.dev>
In-Reply-To: <383713@nixpkgs.nixlore.dev>
References: <383713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383713/commits/4579b6bc198f2f86d89d74745c93267e267e0f4a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had set the "stamped" commit in #382282, a few days before the tags
appeared. The tags are now there, so we can replace them. The hashes
stay the same.
---
 pkgs/servers/sql/postgresql/13.nix    | 3 +--
 pkgs/servers/sql/postgresql/14.nix    | 3 +--
 pkgs/servers/sql/postgresql/15.nix    | 3 +--
 pkgs/servers/sql/postgresql/16.nix    | 3 +--
 pkgs/servers/sql/postgresql/17.nix    | 3 +--
 pkgs/servers/sql/postgresql/libpq.nix | 2 +-
 6 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/13.nix b/pkgs/servers/sql/postgresql/13.nix
index 8f1493c6c366..86a5d5156421 100644
--- a/pkgs/servers/sql/postgresql/13.nix
+++ b/pkgs/servers/sql/postgresql/13.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "13.20";
-  # "Stamp 13.20"
-  rev = "c8f198c3acb59ed858b5b9b88b4fbc55cece544e";
+  rev = "refs/tags/REL_13_20";
   hash = "sha256-GkDtzqwjMJipvr0wykM9Z5Tb0R7WgJA/PGPTVUXxf7Q=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index bee593a35fd2..0268d59f5188 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "14.17";
-  # "Stamp 14.17"
-  rev = "e5cabe28006995d90cc9ebc613dad072c44c7f4a";
+  rev = "refs/tags/REL_14_17";
   hash = "sha256-BvmfxHHTcxRkWZoawvHanQeAuqHnQIh77RQjxPo5fuI=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index c9d7f2f22a2a..1144b4d37a84 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "15.12";
-  # "Stamp 15.12"
-  rev = "50d3d22baba63613d1f1406b2ed460dc9b03c3fc";
+  rev = "refs/tags/REL_15_12";
   hash = "sha256-6my9UzW05iYwTWR9y/VTZ1RQVNudavMFfUT9dpUQ15o=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 6213c4d1b25c..55deb96593b4 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "16.8";
-  # "Stamp 16.8"
-  rev = "71eb35c0b18de96537bd3876ec9bf8075bfd484f";
+  rev = "refs/tags/REL_16_8";
   hash = "sha256-nVUGBuvCDFXozTyEDAAQa+IR3expCdztH90J68FhAXQ=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/17.nix b/pkgs/servers/sql/postgresql/17.nix
index 130ef4216ef8..2a92b186741c 100644
--- a/pkgs/servers/sql/postgresql/17.nix
+++ b/pkgs/servers/sql/postgresql/17.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "17.4";
-  # "Stamp 17.4"
-  rev = "f8554dee417ffc4540c94cf357f7bf7d4b6e5d80";
+  rev = "refs/tags/REL_17_4";
   hash = "sha256-TEpvX28chR3CXiOQsNY12t8WfM9ywoZVX1e/6mj9DqE=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 16f361b1f2a2..90496d855a02 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "postgres";
     repo = "postgres";
     # rev, not tag, on purpose: see generic.nix.
-    rev = "f8554dee417ffc4540c94cf357f7bf7d4b6e5d80";
+    rev = "refs/tags/REL_17_4";
     hash = "sha256-TEpvX28chR3CXiOQsNY12t8WfM9ywoZVX1e/6mj9DqE=";
   };
 
