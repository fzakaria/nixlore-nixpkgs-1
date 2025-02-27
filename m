From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildMozillaMach: prune patches
Date: Thu, 27 Feb 2025 23:46:39 +0000
Message-ID: <385672.patch.fab580ad739a@nixpkgs.nixlore.dev>
In-Reply-To: <385672@nixpkgs.nixlore.dev>
References: <385672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385672/commits/fab580ad739acf2d3fab29bdd4414bfaff8cc9fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are outside the range of package versions we ship.
---
 .../networking/browsers/firefox/common.nix    | 23 -------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 999a90133257..df895e719ccd 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -253,30 +253,7 @@ buildStdenv.mkDerivation {
 
   patches = lib.optionals (lib.versionAtLeast version "111" && lib.versionOlder version "133") [ ./env_var_for_system_dir-ff111.patch ]
   ++ lib.optionals (lib.versionAtLeast version "133") [ ./env_var_for_system_dir-ff133.patch ]
-  ++ lib.optionals (lib.versionAtLeast version "96" && lib.versionOlder version "121") [ ./no-buildconfig-ffx96.patch ]
   ++ lib.optionals (lib.versionAtLeast version "121") [ ./no-buildconfig-ffx121.patch ]
-  ++ lib.optionals (lib.versionOlder version "128.2" || (lib.versionAtLeast version "129" && lib.versionOlder version "130")) [
-    (fetchpatch {
-      # https://bugzilla.mozilla.org/show_bug.cgi?id=1912663
-      name = "cbindgen-0.27.0-compat.patch";
-      url = "https://hg.mozilla.org/integration/autoland/raw-rev/98cd34c7ff57";
-      hash = "sha256-MqgWHgbDedVzDOqY2/fvCCp+bGwFBHqmaJLi/mllZug=";
-    })
-  ]
-  ++ lib.optionals (lib.versionOlder version "122") [ ./bindgen-0.64-clang-18.patch  ]
-  ++ lib.optionals (lib.versionOlder version "123") [
-    (fetchpatch {
-      name = "clang-18.patch";
-      url = "https://hg.mozilla.org/mozilla-central/raw-rev/ba6abbd36b496501cea141e17b61af674a18e279";
-      hash = "sha256-2IpdSyye3VT4VB95WurnyRFtdN1lfVtYpgEiUVhfNjw=";
-    })
-  ]
-  ++ lib.optionals ((lib.versionAtLeast version "129" && lib.versionOlder version "134") || lib.versionOlder version "128.6.0") [
-    # Python 3.12.8 compat
-    # https://bugzilla.mozilla.org/show_bug.cgi?id=1935621
-    # https://phabricator.services.mozilla.com/D231480
-    ./mozbz-1935621-attachment-9442305.patch
-  ]
   ++ [
     # LLVM 19 turned on WASM reference types by default, exposing a bug
     # that broke the Mozilla WASI build. Supposedly, it has been fixed
