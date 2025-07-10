From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-manager-tui: init at 1.1.0
Date: Thu, 10 Jul 2025 09:13:44 +0000
Message-ID: <423993.patch.9490dc0ac1cb@nixpkgs.nixlore.dev>
In-Reply-To: <423993@nixpkgs.nixlore.dev>
References: <423993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423993/commits/9490dc0ac1cb0c2a328f7589b8474fc6b1c88a36
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/systemd-manager-tui/package.nix        | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sy/systemd-manager-tui/package.nix

diff --git a/pkgs/by-name/sy/systemd-manager-tui/package.nix b/pkgs/by-name/sy/systemd-manager-tui/package.nix
new file mode 100644
index 000000000000..7c17039a64f8
--- /dev/null
+++ b/pkgs/by-name/sy/systemd-manager-tui/package.nix
@@ -0,0 +1,28 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "systemd-manager-tui";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Matheus-git";
+    repo = "systemd-manager-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SFzqjd9qxXxuadSxNaCM0eGEWIiGJdXqoyXYqWqKOAc=";
+  };
+
+  cargoHash = "sha256-wMuEh2m07gsOj52Bhd5BnvVRu1uZqOiQurqmcpDylXM=";
+
+  meta = {
+    homepage = "https://github.com/Matheus-git/systemd-manager-tui";
+    description = "Program for managing systemd services through a TUI";
+    mainProgram = "systemd-manager-tui";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vuimuich ];
+  };
+})
