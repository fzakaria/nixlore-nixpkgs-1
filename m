From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: init at 0.4.3
Date: Mon, 30 Dec 2024 11:21:09 +0000
Message-ID: <369358.patch.3c321b3f03f3@nixpkgs.nixlore.dev>
In-Reply-To: <369358@nixpkgs.nixlore.dev>
References: <369358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369358/commits/3c321b3f03f306e01316d7e2ba03a583cd61ecf8
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/op/openlinkhub/package.nix

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
new file mode 100644
index 000000000000..e900eacf869a
--- /dev/null
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -0,0 +1,40 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+  udev,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "openlinkhub";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "jurkovic-nikola";
+    repo = "OpenLinkHub";
+    tag = version;
+    hash = "sha256-MpG2RJdzDGaoXfN8YdxqXttpsjAEslN5xGdkWyDWX/c=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-nDE3GUZl5OBSlhRpJBixUbWhhFMeieidNrSIzOOB/9g=";
+
+  buildInputs = [
+    udev
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/jurkovic-nikola/OpenLinkHub";
+    platforms = lib.platforms.linux;
+    description = "Open source interface for iCUE LINK Hub and other Corsair AIOs, Hubs for Linux";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = lib.licenses.gpl3Only;
+    mainProgram = "OpenLinkHub";
+    changelog = "https://github.com/jurkovic-nikola/OpenLinkHub/releases/tag/${version}";
+  };
+}
