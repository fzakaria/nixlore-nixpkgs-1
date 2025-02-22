From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-gone: 1.1.1 -> 1.2.5
Date: Sat, 22 Feb 2025 01:35:57 +0000
Message-ID: <384103.patch.fe03732502dc@nixpkgs.nixlore.dev>
In-Reply-To: <384103@nixpkgs.nixlore.dev>
References: <384103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384103/commits/fe03732502dcc924928b5e423421982668de17f3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-gone/default.nix   | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git-gone/default.nix b/pkgs/applications/version-management/git-gone/default.nix
index b6b1636aa91d..b131fa6ee7f2 100644
--- a/pkgs/applications/version-management/git-gone/default.nix
+++ b/pkgs/applications/version-management/git-gone/default.nix
@@ -5,27 +5,41 @@
   rustPlatform,
   Security,
   installShellFiles,
+  asciidoctor,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "git-gone";
-  version = "1.1.1";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "swsnr";
     repo = "git-gone";
-    rev = "v${version}";
-    hash = "sha256-j88ZnJ0V8h/fthOWwV6B0ZbzUz7THykqrI2QpOkDT4I=";
+    tag = "v${version}";
+    hash = "sha256-4BhFombZCmv/GNG2OcNlWNKTk2h65yKn1ku734gCBCQ=";
   };
 
+  # remove if updating to rust 1.85
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]'
+  '';
+
   useFetchCargoVendor = true;
-  cargoHash = "sha256-fXdWwGkdMhZA9u/xbvRIV6m88q6SQDahU12ZjQZFu3Y=";
+  cargoHash = "sha256-VjnnrVN+uST99paImI1uNj34CNozid7ZiPslJqvmKCs=";
+
+  # remove if updating to rust 1.85
+  env.RUSTC_BOOTSTRAP = 1;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    asciidoctor
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
   postInstall = ''
+    asciidoctor --backend=manpage git-gone.1.adoc -o git-gone.1
     installManPage git-gone.1
   '';
 
