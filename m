From: =?utf-8?q?Alexander_Maih=C3=B6fner?= <alexander.maihoefner@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codecrafters-cli: init at 29
Date: Mon, 10 Jun 2024 16:28:42 +0000
Message-ID: <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
In-Reply-To: <318847@nixpkgs.nixlore.dev>
References: <318847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318847/commits/fc2c161fe68ea08a830d98a9eec28dbd37dc5973
X-GitHub-Login: amaihoefner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecrafters-cli/package.nix | 29 ++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/co/codecrafters-cli/package.nix

diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
new file mode 100644
index 000000000000..4ce58ee1f097
--- /dev/null
+++ b/pkgs/by-name/co/codecrafters-cli/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+}:
+buildGoModule rec {
+  pname = "codecrafters-cli";
+  version = "29";
+
+  src = fetchFromGitHub {
+    owner = "codecrafters-io";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-h8W9MHKnJCktVn8ZL3agSD7PcihF3Ow/KEElSIPUPlM=";
+  };
+
+  vendorHash = "sha256-TQcxzfiqKeCQZUKLHnPjBa/0WsYJhER3fmr4cRGFknw=";
+
+  nativeBuildInputs = [git];
+
+  meta = with lib; {
+    homepage = "https://github.com/codecrafters-io/cli";
+    description = "Go based command line tool for codecrafters.io";
+    license = licenses.mit;
+    maintainers = [maintainers.amaihoefner];
+    mainProgram = "codecrafters";
+  };
+}
