From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-tasks: init at 0.4.0
Date: Thu, 28 Nov 2024 08:55:40 +0000
Message-ID: <359795.patch.633a8be565a4@nixpkgs.nixlore.dev>
In-Reply-To: <359795@nixpkgs.nixlore.dev>
References: <359795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359795/commits/633a8be565a4b507868c901b3db92dc5a6ec45b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e36c592733b2928e7b6d3d33782a383e1d49d173)
---
 pkgs/by-name/va/vault-tasks/package.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/va/vault-tasks/package.nix

diff --git a/pkgs/by-name/va/vault-tasks/package.nix b/pkgs/by-name/va/vault-tasks/package.nix
new file mode 100644
index 000000000000..a2fe3177c89e
--- /dev/null
+++ b/pkgs/by-name/va/vault-tasks/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "vault-tasks";
+  version = "0.4.0";
+  src = fetchFromGitHub {
+    owner = "louis-thevenet";
+    repo = "vault-tasks";
+    rev = "v${version}";
+    hash = "sha256-owpdBkJwSTLtRhPdQMybZpfrZyww1zwFIydFdZb76Uo=";
+  };
+  cargoHash = "sha256-7AZItl459Gsqd6I5MNhJm6cH7Oze3wCsejJGztPSICw=";
+
+  postInstall = "install -Dm444 desktop/vault-tasks.desktop -t $out/share/applications";
+
+  meta = {
+    description = "TUI Markdown Task Manager";
+    longDescription = ''
+      vault-tasks is a TUI Markdown task manager.
+      It will parse any Markdown file or vault and display the tasks it contains.
+    '';
+    homepage = "https://github.com/louis-thevenet/vault-tasks";
+    license = lib.licenses.mit;
+    mainProgram = "vault-tasks";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+}
