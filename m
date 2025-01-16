From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinaryWrapper: fix compiling with clang
Date: Thu, 16 Jan 2025 07:47:12 +0000
Message-ID: <374243.patch.3aadd30566e2@nixpkgs.nixlore.dev>
In-Reply-To: <374243@nixpkgs.nixlore.dev>
References: <374243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374243/commits/3aadd30566e21de2e9ecf6e179a35be7ae5dab2f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makeBinaryWrapper/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index 23a8445c9af7..3ee645ad91f8 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -16,6 +16,9 @@ makeSetupHook {
   substitutions = {
     cc = "${cc}/bin/${cc.targetPrefix}cc ${
       lib.escapeShellArgs (map (s: "-fsanitize=${s}") sanitizers)
+      + lib.optionalString (
+        cc.isClang && !cc.stdenv.hostPlatform.isDarwin
+      ) "--ld-path=${cc.targetPrefix}ld"
     }";
   };
 
