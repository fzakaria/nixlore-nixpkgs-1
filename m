From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] top-git: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:16:44 +0000
Message-ID: <601255.patch.739f018b319f@nixpkgs.nixlore.dev>
In-Reply-To: <601255@nixpkgs.nixlore.dev>
References: <601255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601255/commits/739f018b319f4c7926fcbf5d5c08906c76d379c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/top-git/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/to/top-git/package.nix b/pkgs/by-name/to/top-git/package.nix
index 9511ff17d862..27be93f37d1e 100644
--- a/pkgs/by-name/to/top-git/package.nix
+++ b/pkgs/by-name/to/top-git/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   git,
   perl,
+  bashNonInteractive,
+  gawk,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,11 +21,20 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     git
   ];
 
+  # Shebangs of tg, the tg-* commands and the awk scripts
+  buildInputs = [
+    bashNonInteractive
+    gawk
+  ];
+
   postInstall = ''
     install -Dm644 README -t "$out/share/doc/${pname}-${version}/"
     install -Dm755 contrib/tg-completion.bash -t "$out/share/bash-completion/completions/"
