From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buildMozillaMach: update patches
Date: Tue, 03 Sep 2024 16:01:29 +0000
Message-ID: <339285.patch.1f7e8091666d@nixpkgs.nixlore.dev>
In-Reply-To: <339285@nixpkgs.nixlore.dev>
References: <339285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339285/commits/1f7e8091666d506cec7a1384cbbc5f018f2174cb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Drop nvidia wayland patches
- Retarget cbindgen patch for version 129 and versions before 128
---
 .../networking/browsers/firefox/common.nix    | 20 +------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 15d958a3607f..f5501f7d9de5 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -237,7 +237,7 @@ buildStdenv.mkDerivation {
   patches = lib.optionals (lib.versionAtLeast version "111") [ ./env_var_for_system_dir-ff111.patch ]
   ++ lib.optionals (lib.versionAtLeast version "96" && lib.versionOlder version "121") [ ./no-buildconfig-ffx96.patch ]
   ++ lib.optionals (lib.versionAtLeast version "121") [ ./no-buildconfig-ffx121.patch ]
-  ++ lib.optionals (lib.versionOlder version "131") [
+  ++ lib.optionals (lib.versionOlder version "128" || (lib.versionAtLeast version "129" && lib.versionOlder version "130")) [
     (fetchpatch {
       # https://bugzilla.mozilla.org/show_bug.cgi?id=1912663
       name = "cbindgen-0.27.0-compat.patch";
@@ -245,24 +245,6 @@ buildStdenv.mkDerivation {
       hash = "sha256-MqgWHgbDedVzDOqY2/fvCCp+bGwFBHqmaJLi/mllZug=";
     })
   ]
-  ++ lib.optionals (lib.versionOlder version "130" && lib.versionAtLeast version "128") [
-    # https://bugzilla.mozilla.org/show_bug.cgi?id=1898476
-    (fetchpatch {
-      name = "mozbz-1898476-1.patch";
-      url = "https://hg.mozilla.org/mozilla-central/raw-rev/f9323daf7abe";
-      hash = "sha256-fvIowXJLWnm16LeiSz6EasGypTi1ilG+s/T6+lNLbMQ=";
-    })
-    (fetchpatch {
-      name = "mozbz-1898476-2.patch";
-      url = "https://hg.mozilla.org/mozilla-central/raw-rev/a264ff9e9f6f";
-      hash = "sha256-9vkI/Ho4BXvLnoRGdfTzUODcIlA6K3RjbdhZjb/LEz0=";
-    })
-    (fetchpatch {
-      name = "mozbz-1898476-3.patch";
-      url = "https://hg.mozilla.org/mozilla-central/raw-rev/eb230ecdf8eb";
-      hash = "sha256-IaLltxf5W1WEzxvbi10wphqXVQPtBiLc2zlk38CIiz4=";
-    })
-  ]
   ++ lib.optionals (lib.versionOlder version "122") [ ./bindgen-0.64-clang-18.patch  ]
   ++ lib.optionals (lib.versionOlder version "123") [
     (fetchpatch {
