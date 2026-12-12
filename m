From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] terminal-colors: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:19:44 +0000
Message-ID: <601257.patch.490a5dc4d4a1@nixpkgs.nixlore.dev>
In-Reply-To: <601257@nixpkgs.nixlore.dev>
References: <601257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601257/commits/490a5dc4d4a1f4bbf0cb3ace57b8a7077266bd52
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-colors/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-colors/package.nix b/pkgs/by-name/te/terminal-colors/package.nix
index 4987015f30e7..563f6d2516ff 100644
--- a/pkgs/by-name/te/terminal-colors/package.nix
+++ b/pkgs/by-name/te/terminal-colors/package.nix
@@ -21,8 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KRoP/Reo5nDKJYG9zVTVpoYL7soAGMNk46vDoaLfnv4=";
   };
 
-  buildInputs = [ python3 ];
-  nativeBuildInputs = [ help2man ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    python3 # Shebang of terminal-colors
+  ];
+  nativeBuildInputs = [
+    help2man
+    python3 # Runs terminal-colors for help2man
+  ];
 
   postPatch =
     # This sed command modifies output of --version command in way that
