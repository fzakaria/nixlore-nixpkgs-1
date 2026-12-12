From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] procmail: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:37 +0000
Message-ID: <601311.patch.d2251dedc1dc@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/d2251dedc1dcc95484909b2d680245851223b45d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/procmail/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/procmail/package.nix b/pkgs/by-name/pr/procmail/package.nix
index 19041cefc29f..3af1a7965cf1 100644
--- a/pkgs/by-name/pr/procmail/package.nix
+++ b/pkgs/by-name/pr/procmail/package.nix
@@ -4,6 +4,7 @@
   gcc14Stdenv,
   fetchurl,
   fetchpatch,
+  bashNonInteractive,
   buildPackages,
 }@args:
 
@@ -20,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "UU6kMzOXg+ld+TIeeUdx5Ih7mCOsVf2yRpcCz2m9OYk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/mailstat
+  buildInputs = [ bashNonInteractive ];
+
   patches = [
     # Avoid benchmarking the build machine to determine compilation results
     # https://build.opensuse.org/projects/server:mail/packages/procmail/files/reproducible.patch?expand=1
