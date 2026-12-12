From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] leafnode1: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:33 +0000
Message-ID: <601311.patch.f80364483e18@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/f80364483e18f44e5b19c378dc7fc8eaea549729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leafnode1/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/le/leafnode1/package.nix b/pkgs/by-name/le/leafnode1/package.nix
index 87c69dc6c234..b4b4628a6d4b 100644
--- a/pkgs/by-name/le/leafnode1/package.nix
+++ b/pkgs/by-name/le/leafnode1/package.nix
@@ -16,8 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-ipv6"
+    "PCRE2CONFIG=${lib.getExe' (lib.getDev pcre2) "pcre2-config"}"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ pcre2 ];
 
   meta = {
