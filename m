From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSEnvBubblewrap: set meta.mainProgram
Date: Sat, 23 Nov 2024 19:31:07 +0000
Message-ID: <358550.patch.e6199124df8e@nixpkgs.nixlore.dev>
In-Reply-To: <358550@nixpkgs.nixlore.dev>
References: <358550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358550/commits/e6199124df8e78eb8e5d5a3dfaa8e74ba9c76b51
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 5926d4e6d045..3a340c4766c4 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -321,7 +321,7 @@ runCommandLocal name
   (
     nameAttrs
     // {
-      inherit nativeBuildInputs meta;
+      inherit nativeBuildInputs;
 
       passthru = passthru // {
         env =
@@ -337,6 +337,10 @@ runCommandLocal name
             '';
         inherit args fhsenv;
       };
+
+      meta = {
+        mainProgram = executableName;
+      } // meta;
     }
   )
   ''
