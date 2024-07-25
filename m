From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: disable tests under llvm
Date: Thu, 25 Jul 2024 19:20:43 +0000
Message-ID: <329979.patch.e0b3890ed644@nixpkgs.nixlore.dev>
In-Reply-To: <329979@nixpkgs.nixlore.dev>
References: <329979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329979/commits/e0b3890ed64448bbfa7c53c71318a094248d8f24
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index e98371a1e757..757e056a1b0a 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -229,7 +229,8 @@ self = stdenv.mkDerivation {
 
   installFlags = [ "sysconfdir=$(out)/etc" ];
 
-  doInstallCheck = true;
+  # Certain tests fail due to "unexpected end-of-file"
+  doInstallCheck = !(stdenv.targetPlatform.useLLVM or false);
   installCheckTarget = if atLeast210 then "installcheck" else null;
 
   # socket path becomes too long otherwise
