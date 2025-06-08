From: "jack" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fosrl-gerbil: init at 1.0.0
Date: Sun, 08 Jun 2025 10:28:04 +0000
Message-ID: <414975.patch.f605e57c4b21@nixpkgs.nixlore.dev>
In-Reply-To: <414975@nixpkgs.nixlore.dev>
References: <414975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414975/commits/f605e57c4b215e8404b3bfb26ebd8e47841e540b
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-gerbil/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/fo/fosrl-gerbil/package.nix

diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
new file mode 100644
index 000000000000..fc2f5a5fabce
--- /dev/null
+++ b/pkgs/by-name/fo/fosrl-gerbil/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  iptables,
+  fetchFromGitHub,
+  buildGoModule,
+  replaceVars,
+}:
+
+buildGoModule rec {
+  pname = "fosrl-gerbil";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "fosrl";
+    repo = "gerbil";
+    tag = version;
+    hash = "sha256-6ZmnokXmn4KIfNZT9HrraYP4fjfY2C0sK+xAJyq/pkU=";
+  };
+  # patch out the /usr/sbin/iptables
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail '/usr/sbin/iptables' '${lib.getExe iptables}'
+  '';
+
+  vendorHash = "sha256-lYJjw+V94oxILu+akUnzGACtsU7CLGwljysRvyUk+yA=";
+
+  meta = {
+    description = "Simple WireGuard interface management server";
+    mainProgram = "gerbil";
+    homepage = "https://github.com/fosrl/gerbil";
+    changelog = "https://github.com/fosrl/gerbil/releases/tag/${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ jackr ];
+    platforms = lib.platforms.linux;
+  };
+}
