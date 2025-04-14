From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ain: 1.4.1 -> 1.6.0
Date: Mon, 14 Apr 2025 20:41:37 +0000
Message-ID: <398666.patch.b301c11376be@nixpkgs.nixlore.dev>
In-Reply-To: <398666@nixpkgs.nixlore.dev>
References: <398666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398666/commits/b301c11376be9ddccaf6335802cdb84d82a6ea57
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/ain/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ai/ain/package.nix b/pkgs/by-name/ai/ain/package.nix
index 3b6d29815fc9..22b8ca8b173e 100644
--- a/pkgs/by-name/ai/ain/package.nix
+++ b/pkgs/by-name/ai/ain/package.nix
@@ -4,31 +4,34 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ain";
-  version = "1.4.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "jonaslu";
     repo = "ain";
-    rev = "v${version}";
-    hash = "sha256-JEavBPnF3WW6oCZ1OC8g1dZev4qC7bi74/q2nvXK3mo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jZTdFA3ZNb0xIN7+ne5bz6jMpj4jqZ/JHxz2x83fBm8=";
   };
 
-  vendorHash = "sha256-+72Y8SKvx7KBK5AIBWKlDqQYpHnZc9CNxCdo4yakPb0=";
+  vendorHash = "sha256-VLn7JPYYFmQ/9c0zKHWJBqtxwCbWgsN4FHlXrQiKMj4=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X=main.gitSha=${src.rev}"
+    "-X=main.gitSha=${finalAttrs.src.tag}"
   ];
 
-  meta = with lib; {
+  # need network
+  doCheck = false;
+
+  meta = {
     description = "HTTP API client for the terminal";
     homepage = "https://github.com/jonaslu/ain";
-    changelog = "https://github.com/jonaslu/ain/releases/tag/${src.rev}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    changelog = "https://github.com/jonaslu/ain/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "ain";
   };
-}
+})
