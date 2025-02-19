From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenderly: init at 1.6.5
Date: Wed, 19 Feb 2025 14:19:24 +0000
Message-ID: <383394.patch.8fbdb750323d@nixpkgs.nixlore.dev>
In-Reply-To: <383394@nixpkgs.nixlore.dev>
References: <383394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383394/commits/8fbdb750323dd0c45ec4df5fc61049b9e5049cd5
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenderly-cli/package.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/te/tenderly-cli/package.nix

diff --git a/pkgs/by-name/te/tenderly-cli/package.nix b/pkgs/by-name/te/tenderly-cli/package.nix
new file mode 100644
index 000000000000..8557eae4f061
--- /dev/null
+++ b/pkgs/by-name/te/tenderly-cli/package.nix
@@ -0,0 +1,28 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "tenderly";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "Tenderly";
+    repo = "tenderly-cli";
+    tag = "v${version}";
+    hash = "sha256-7l6Od/U8vVZ1oKlmvMAUBQIT78aYwf7q3IjTbpmw1Nk=";
+  };
+
+  vendorHash = "sha256-HIR9iNcS5LUJyae3oz7d8enB6J8CDKRnsTnYUvOJYSI=";
+
+  meta = {
+    description = "Suite of development tools that allows you to debug, monitor and track the execution of your smart contracts";
+    homepage = "https://github.com/Tenderly/tenderly-cli";
+    changelog = "https://github.com/Tenderly/tenderly-cli/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ codebam ];
+    mainProgram = "tenderly";
+  };
+}
