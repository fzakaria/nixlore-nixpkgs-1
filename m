From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctlptl: build only main executable
Date: Thu, 23 May 2024 14:27:59 +0000
Message-ID: <314006.patch.37070309cda1@nixpkgs.nixlore.dev>
In-Reply-To: <314006@nixpkgs.nixlore.dev>
References: <314006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314006/commits/37070309cda1e719f65f1eff06b9128d9ba13392
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ctlptl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/ctlptl/default.nix b/pkgs/development/tools/ctlptl/default.nix
index 3c2abdd45497..c97ef2a7c2fa 100644
--- a/pkgs/development/tools/ctlptl/default.nix
+++ b/pkgs/development/tools/ctlptl/default.nix
@@ -15,6 +15,8 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  subPackages = [ "cmd/ctlptl" ];
+
   ldflags = [
     "-s"
     "-w"
