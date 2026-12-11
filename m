From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: correctly escape CPE strings
Date: Fri, 11 Dec 2026 18:24:31 +0000
Message-ID: <600947.patch.51399cc92351@nixpkgs.nixlore.dev>
In-Reply-To: <600947@nixpkgs.nixlore.dev>
References: <600947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600947/commits/51399cc923514c057142222d50354e660ef177b1
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 42bffbc33de4..6841a215bcde 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -437,7 +437,11 @@ let
       target_hw,
       other,
     }:
-    "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${language}:${sw_edition}:${target_sw}:${target_hw}:${other}";
+    let
+      # Note: `-`, `_`, and `.` don't need escaping, `:` is the delimiter, and `*` is a frequently used wildcard.
+      escapeFormattedString = lib.escape (lib.stringToCharacters "`~!@#$%^&()+=[]{}'\",<>?/\\;|");
+    in
+    escapeFormattedString "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${language}:${sw_edition}:${target_sw}:${target_hw}:${other}";
   possibleCPEPartsFuns = [
     (vendor: version: {
       success = true;
