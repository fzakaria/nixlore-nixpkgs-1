From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "amazon-ec2-metadata-mock: init at 1.13.0"
Date: Mon, 17 Feb 2025 15:28:48 +0000
Message-ID: <382859.patch.99678b61c639@nixpkgs.nixlore.dev>
In-Reply-To: <382859@nixpkgs.nixlore.dev>
References: <382859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382859/commits/99678b61c6390d4290efe996d86cfe0ad1f8c166
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../am/amazon-ec2-metadata-mock/package.nix   | 43 -------------------
 1 file changed, 43 deletions(-)
 delete mode 100644 pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix

diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
deleted file mode 100644
index e69614c4ee15..000000000000
--- a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
-}:
-
-buildGoModule rec {
-  pname = "amazon-ec2-metadata-mock";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "aws";
-    repo = "amazon-ec2-metadata-mock";
-    tag = "v${version}";
-    hash = "sha256-gqzROHfwhd3i1GWSp58dBKjS1EU7Xu0Fqbzv2PoLaF8=";
-  };
-
-  vendorHash = "sha256-Px4vhFW1mhXbBuPbxEpukmeLZewF7zooOXKxL8sEFLU=";
-
-  subPackages = [ "cmd/ec2-metadata-mock" ];
-
-  doInstallCheck = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  versionCheckProgram = "${builtins.placeholder "out"}/bin/ec2-metadata-mock";
-
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Tool to simulate Amazon EC2 instance metadata";
-    homepage = "https://github.com/aws/amazon-ec2-metadata-mock";
-    license = lib.licenses.asl20;
-    mainProgram = "ec2-metadata-mock";
-    maintainers = with lib.maintainers; [ arianvp ];
-  };
-}
