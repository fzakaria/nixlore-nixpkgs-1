From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: correctly escape CPE strings
Date: Fri, 11 Dec 2026 18:24:31 +0000
Message-ID: <600947.patch.7910f142dd27@nixpkgs.nixlore.dev>
In-Reply-To: <600947@nixpkgs.nixlore.dev>
References: <600947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600947/commits/7910f142dd27252796b67514e689f0ddcee0bf93
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 42bffbc33de4..d56b6b6f5db1 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -28,6 +28,8 @@ let
     warn
     all
     groupBy
+    escape
+    stringToCharacters
     ;
 
   inherit (lib.lists)
@@ -75,6 +77,9 @@ let
   # messages and make problems easier to spot.
   inHydra = config.inHydra or false;
 
+  # For CPEs. Note: `-`, `_`, and `.` don't need escaping, `:` is the delimiter, and `*` is a frequently used wildcard.
+  escapeFormattedString = escape (stringToCharacters "`~!@#$%^&()+=[]{}'\",<>?/\\;|");
+
   allowUnfree = config.allowUnfree || getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
 
   allowNonSource =
@@ -437,7 +442,7 @@ let
       target_hw,
       other,
     }:
-    "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${language}:${sw_edition}:${target_sw}:${target_hw}:${other}";
+    escapeFormattedString "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${language}:${sw_edition}:${target_sw}:${target_hw}:${other}";
   possibleCPEPartsFuns = [
     (vendor: version: {
       success = true;
