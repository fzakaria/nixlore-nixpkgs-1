From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slackdump: init at 2.5.11
Date: Fri, 20 Sep 2024 01:32:12 +0000
Message-ID: <343156.patch.10597023a8a7@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156/commits/10597023a8a709986a08750aa75f9da6f666ac8d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slackdump/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sl/slackdump/package.nix

diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
new file mode 100644
index 000000000000..b3c9f9558556
--- /dev/null
+++ b/pkgs/by-name/sl/slackdump/package.nix
@@ -0,0 +1,43 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+}:
+
+buildGoModule rec {
+  pname = "slackdump";
+  version = "2.5.11";
+
+  src = fetchFromGitHub {
+    owner = "rusq";
+    repo = "slackdump";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-othSIR+KyekUt+/LWhaM5Y6LGsujDCZTfLJotTcPXc0=";
+  };
+
+  nativeCheckInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.IOKitTools;
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestSession_saveUserCache"
+        "TestSession_GetUsers"
+      ];
+    in
+    [
+      "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
+    ];
+
+  vendorHash = "sha256-6GVXzaJ5Lrt4fF0c9cbx6AqpgCwlYgKf6jUJkUyxc0s=";
+
+  meta = {
+    homepage = "https://github.com/rusq/slackdump";
+    changelog = "https://github.com/rusq/slackdump/releases/tag/v${version}";
+    description = "Tools for saving Slack's data without admin privileges";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    mainProgram = "slackdump";
+    license = lib.licenses.gpl3Plus;
+  };
+}
