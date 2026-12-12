From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] somafm-cli: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:08 +0000
Message-ID: <601098.patch.f28575945f90@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/f28575945f905e68221483c6804b74118d83d5ea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/somafm-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/so/somafm-cli/package.nix b/pkgs/by-name/so/somafm-cli/package.nix
index bee083179b58..c417f9f5b0b6 100644
--- a/pkgs/by-name/so/somafm-cli/package.nix
+++ b/pkgs/by-name/so/somafm-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   curl,
   jq,
@@ -19,8 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1h5p9qsczgfr450sklh2vkllcpzb7nicbs8ciyvkavh3d7hds0yy";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of somafm
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -m0755 -D src/somafm $out/bin/somafm
     wrapProgram $out/bin/somafm --prefix PATH ":" "${
