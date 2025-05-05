From: "Pascal Dietrich" <pascal.1.dietrich@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] andcli: init at 2.1.3
Date: Mon, 05 May 2025 20:00:24 +0000
Message-ID: <404465.patch.007a2be65fdd@nixpkgs.nixlore.dev>
In-Reply-To: <404465@nixpkgs.nixlore.dev>
References: <404465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404465/commits/007a2be65fddbaf30e29a479e7de7327d03b7886
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andcli/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/an/andcli/package.nix

diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
new file mode 100644
index 000000000000..eef0b52280f0
--- /dev/null
+++ b/pkgs/by-name/an/andcli/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "andcli";
+  version = "2.1.3";
+
+  subPackages = [ "cmd/andcli" ];
+
+  src = fetchFromGitHub {
+    owner = "tjblackheart";
+    repo = "andcli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MfhChaowSkCggeyubYdlcmU3+dd+yXlVrgdr85xjlI8=";
+  };
+
+  vendorHash = "sha256-C5XW3nxTUjcH6YaFYSxuKdtMF5SvrbOjErWIQXNwSJA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/tjblackheart/andcli/v2/internal/buildinfo.Commit=${finalAttrs.src.tag}"
+    "-X github.com/tjblackheart/andcli/v2/internal/buildinfo.AppVersion=${finalAttrs.src.tag}"
+  ];
+
+  # As stated in #404465 the versionCheckHook does not work so it is not used here
+
+  meta = {
+    homepage = "https://github.com/tjblackheart/andcli";
+    description = "2FA TUI for your shell";
+    changelog = "https://github.com/tjblackheart/andcli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "andcli";
+  };
+})
