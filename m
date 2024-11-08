From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] livepeer: add passthru.updateScript
Date: Fri, 08 Nov 2024 04:29:31 +0000
Message-ID: <354396.patch.bac24e86853b@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396/commits/bac24e86853b476642a03ec74a9ec15837c53dcc
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index 6fa1c4b8e6e8..945eae96d7ec 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   ffmpeg,
   gnutls,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -17,13 +18,10 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "livepeer";
     repo = "go-livepeer";
-    rev = "v${version}";
-    sha256 = "sha256-cOxIL093Mi+g9Al/SQJ6vdaeBAXUN6ZGsSaVvEIiJpU=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cOxIL093Mi+g9Al/SQJ6vdaeBAXUN6ZGsSaVvEIiJpU=";
   };
 
-  # livepeer_cli has a vendoring problem
-  subPackages = [ "cmd/livepeer" ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -31,11 +29,13 @@ buildGoModule rec {
     gnutls
   ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Official Go implementation of the Livepeer protocol";
     homepage = "https://livepeer.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ elitak ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ elitak ];
     mainProgram = "livepeer";
   };
 }
