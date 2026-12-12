From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos-shell: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:47:05 +0000
Message-ID: <601280.patch.53bcdb2b402a@nixpkgs.nixlore.dev>
In-Reply-To: <601280@nixpkgs.nixlore.dev>
References: <601280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601280/commits/53bcdb2b402a2172bca3ddc254953fa48bd26c6f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-shell/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-shell/package.nix b/pkgs/by-name/ni/nixos-shell/package.nix
index 237195bb2014..d9cc826ea6d8 100644
--- a/pkgs/by-name/ni/nixos-shell/package.nix
+++ b/pkgs/by-name/ni/nixos-shell/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   nix,
   jq,
   fetchFromGitHub,
@@ -19,8 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-sVlbbhRVpAJ8fcjdwJFXlw9MOpb9aqFmAzDCzDi0jqo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of nixos-shell
+  buildInputs = [ bashNonInteractive ];
+
   postInstall = ''
     wrapProgram $out/bin/nixos-shell \
       --prefix PATH : ${
