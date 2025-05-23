From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubie: add fish completion
Date: Fri, 23 May 2025 11:16:58 +0000
Message-ID: <410119.patch.1d8ea85cdaf8@nixpkgs.nixlore.dev>
In-Reply-To: <410119@nixpkgs.nixlore.dev>
References: <410119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410119/commits/1d8ea85cdaf870196d91915c0793e12f4f939aad
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubie/package.nix b/pkgs/by-name/ku/kubie/package.nix
index 70603e620d1c..0b305dfe42eb 100644
--- a/pkgs/by-name/ku/kubie/package.nix
+++ b/pkgs/by-name/ku/kubie/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    installShellCompletion completion/kubie.bash
+    installShellCompletion completion/kubie.{bash,fish}
 
     wrapProgram "$out/bin/kubie" \
       --prefix PATH : "${
