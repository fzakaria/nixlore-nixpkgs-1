From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stenc: install bash completions
Date: Wed, 08 Jan 2025 22:42:57 +0000
Message-ID: <372236.patch.4a7f6d997ae8@nixpkgs.nixlore.dev>
In-Reply-To: <372236@nixpkgs.nixlore.dev>
References: <372236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372236/commits/4a7f6d997ae8b996eaee4960fd2180d7bf05ccab
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stenc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/st/stenc/package.nix b/pkgs/by-name/st/stenc/package.nix
index 404fc89b303f..58c82ca15e54 100644
--- a/pkgs/by-name/st/stenc/package.nix
+++ b/pkgs/by-name/st/stenc/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   pkg-config,
   pandoc,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,10 +29,15 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
     pandoc
+    installShellFiles
   ];
 
   doCheck = true;
 
+  postInstall = ''
+    installShellCompletion --bash bash-completion/stenc
+  '';
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
