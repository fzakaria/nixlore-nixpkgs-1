From: "Dlurak" <84224239+Dlurak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moxide: init at 0.1.0
Date: Fri, 27 Dec 2024 17:53:04 +0000
Message-ID: <368597.patch.35d4823c41ad@nixpkgs.nixlore.dev>
In-Reply-To: <368597@nixpkgs.nixlore.dev>
References: <368597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368597/commits/35d4823c41ad0590a17defdafd250734a48f3c35
X-GitHub-Login: Dlurak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moxide/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/mo/moxide/package.nix

diff --git a/pkgs/by-name/mo/moxide/package.nix b/pkgs/by-name/mo/moxide/package.nix
new file mode 100644
index 000000000000..2d2ac506f0fa
--- /dev/null
+++ b/pkgs/by-name/mo/moxide/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "moxide";
+  version = "0.1.0";
+
+  cargoHash = "sha256-MqJ3lxnzvvmNXEMgx0su8vRDXAZbNtPuuphNzjeMN+w=";
+  src = fetchFromGitHub {
+    owner = "dlurak";
+    repo = "moxide";
+    tag = "v${version}";
+    hash = "sha256-XYEcMaHqu84aKIcV0pQZXl4sIeH9BkRGA2gcwZveXCU=";
+  };
+
+  meta = {
+    description = "Tmux session manager with a modular configuration";
+    mainProgram = "moxide";
+    homepage = "https://github.com/dlurak/moxide";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dlurak ];
+  };
+}
