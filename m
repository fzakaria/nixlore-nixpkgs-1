From: "Hunter Haugen" <hunter@haugens.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwebkit: Upstream patch for python 3.9 json
Date: Thu, 28 Mar 2024 05:09:12 +0000
Message-ID: <299651.patch.acd985cdae29@nixpkgs.nixlore.dev>
In-Reply-To: <299651@nixpkgs.nixlore.dev>
References: <299651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299651/commits/acd985cdae29841752486465856b887653779517
X-GitHub-Login: hunner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.15/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 6334217f7458..80d75b8cf880 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -196,6 +196,11 @@ let
       ./qtwebengine-darwin-checks.patch
     ];
     qtwebkit = [
+      (fetchpatch {
+        name = "qtwebkit-python39-json.patch";
+        url = "https://github.com/qtwebkit/qtwebkit/commit/78360c01c796b6260bf828bc9c8a0ef73c5132fd.patch";
+        sha256 = "yCX/UL666BPxjnxT6rIsUrJsPcSWHhZwMFJfuHhbkhk=";
+      })
       (fetchpatch {
         name = "qtwebkit-bison-3.7-build.patch";
         url = "https://github.com/qtwebkit/qtwebkit/commit/d92b11fea65364fefa700249bd3340e0cd4c5b31.patch";
