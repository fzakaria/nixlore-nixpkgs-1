From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] dkimproxy: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:30 +0000
Message-ID: <601311.patch.df876264965e@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/df876264965e3121d82c0e5c7d7c40cfb09c4417
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dk/dkimproxy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dk/dkimproxy/package.nix b/pkgs/by-name/dk/dkimproxy/package.nix
index f23096b2da4d..f26bcd74711d 100644
--- a/pkgs/by-name/dk/dkimproxy/package.nix
+++ b/pkgs/by-name/dk/dkimproxy/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    perlPackages.perl # Run by configure to check for Mail::DKIM and Net::Server
+  ];
   buildInputs = [ perlPackages.perl ];
   propagatedBuildInputs = with perlPackages; [
     CryptX
