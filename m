From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termshot: use finalAttrs pattern
Date: Sun, 16 Mar 2025 17:27:30 +0000
Message-ID: <390438.patch.b52709854ca0@nixpkgs.nixlore.dev>
In-Reply-To: <390438@nixpkgs.nixlore.dev>
References: <390438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390438/commits/b52709854ca0c8bb6434df8fae313c1ea3bd1ee9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termshot/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
index 3a371200ad84..1c6409d656ea 100644
--- a/pkgs/by-name/te/termshot/package.nix
+++ b/pkgs/by-name/te/termshot/package.nix
@@ -5,14 +5,15 @@
   versionCheckHook,
   nix-update-script,
 }:
-buildGoModule rec {
+
+buildGoModule (finalAttrs: {
   pname = "termshot";
   version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "termshot";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vkxOUo1RyzZBN2+wRn8yWV930HrKRJnPwpHnxza5GNE=";
   };
 
@@ -21,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/homeport/termshot/internal/cmd.version=${version}"
+    "-X github.com/homeport/termshot/internal/cmd.version=${finalAttrs.version}"
   ];
 
   checkFlags = [ "-skip=^TestPtexec$" ];
@@ -35,9 +36,9 @@ buildGoModule rec {
   meta = {
     description = "Creates screenshots based on terminal command output";
     homepage = "https://github.com/homeport/termshot";
-    changelog = "https://github.com/homeport/termshot/releases/tag/v${version}";
+    changelog = "https://github.com/homeport/termshot/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "termshot";
   };
-}
+})
