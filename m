From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] universal-ctags: add binary symlink for `universal-ctags`
Date: Sun, 08 Sep 2024 23:59:24 +0000
Message-ID: <340631.patch.f01a86ac0b42@nixpkgs.nixlore.dev>
In-Reply-To: <340631@nixpkgs.nixlore.dev>
References: <340631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340631/commits/f01a86ac0b42883689c9f63a2de2c7eeba9315fb
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tools like Zoekt expect `ctags`-esque tools to have unique binary names in
order to find them (turns out, there are a lot of "ctags" projects out there.)
Add an alias in order to help it out.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/tools/misc/universal-ctags/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
index 3297775bc53e..09186886d507 100644
--- a/pkgs/development/tools/misc/universal-ctags/default.nix
+++ b/pkgs/development/tools/misc/universal-ctags/default.nix
@@ -60,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs misc/*
   '';
 
+  # some tools like 'zoekt' want an unambiguous binary name, so give it to them
+  postInstall = ''
+    ln -s $out/bin/ctags $out/bin/universal-ctags
+  '';
+
   doCheck = true;
 
   checkFlags = [
