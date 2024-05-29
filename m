From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ghidra.buildGhidraExtension: improve compatibility with darwin
Date: Wed, 29 May 2024 16:17:06 +0000
Message-ID: <315672.patch.353ccf0c46ba@nixpkgs.nixlore.dev>
In-Reply-To: <315672@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672/commits/353ccf0c46baa5f26ed1eb47e49f41f6edb06b36
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build-extension.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
index 49d68b2f81ee..ff4fdda0ac6e 100644
--- a/pkgs/tools/security/ghidra/build-extension.nix
+++ b/pkgs/tools/security/ghidra/build-extension.nix
@@ -26,11 +26,16 @@ let
       preBuild = ''
         # Set project name, otherwise defaults to directory name
         echo -e '\nrootProject.name = "${pname}"' >> settings.gradle
+        # A config directory needs to exist when ghidra's GHelpBuilder is run
+        export XDG_CONFIG_HOME="''${XDG_CONFIG_HOME:-$(mktemp -d)}"
         ${args.preBuild or ""}
       '';
 
+      # Needed to run gradle on darwin
+      __darwinAllowLocalNetworking = true;
+
       gradleBuildTask = args.gradleBuildTask or "buildExtension";
-      gradleFlags = args.gradleFlags or [] ++ [ "-PGHIDRA_INSTALL_DIR=${ghidra}/lib/ghidra" ];
+      gradleFlags = args.gradleFlags or [ ] ++ [ "-PGHIDRA_INSTALL_DIR=${ghidra}/lib/ghidra" ];
 
       installPhase = args.installPhase or ''
         runHook preInstall
