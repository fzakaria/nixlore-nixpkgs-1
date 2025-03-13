From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] kdePackages.kwin: 6.3.3 -> 6.3.3.1
Date: Thu, 13 Mar 2025 03:19:58 +0000
Message-ID: <389421.patch.f335c14d5721@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/f335c14d5721d5fc1162be87f35de6c21497355a
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 6 +++---
 pkgs/kde/plasma/kwin/default.nix       | 3 ---
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 438f8c144d3c..9fc859c3d4d1 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -130,9 +130,9 @@
     "hash": "sha256-CWnPuFAIe5Y6+5WqDoqBzix6LgMl9AjFdydSWf6t5sw="
   },
   "kwin": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kwin-6.3.3.tar.xz",
-    "hash": "sha256-tyf7kWRrLrukNK+D0F4EESe4ruTeMerMHKz5BAXIti8="
+    "version": "6.3.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.3/kwin-6.3.3.1.tar.xz",
+    "hash": "sha256-ExkWnEQp/4QzuqKJkaWG/Nqlf3h/kGrnqDSGKTMi17g="
   },
   "kwrited": {
     "version": "6.3.3",
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 752c32ea4d87..0d78ac721cf2 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -33,9 +33,6 @@ mkKdeDerivation {
 
   postPatch = ''
     patchShebangs src/plugins/strip-effect-metadata.py
-
-    # FIXME: remove this when fixed upstream
-    substituteInPlace CMakeLists.txt --replace-fail 'set(PROJECT_VERSION "6.3.2")' 'set(PROJECT_VERSION "6.3.3")'
   '';
 
   # TZDIR may be unset when running through the kwin_wayland wrapper,
