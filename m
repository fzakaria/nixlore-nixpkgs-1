From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apprun-cli: init at 0.0.2
Date: Fri, 14 Feb 2025 11:24:29 +0000
Message-ID: <382012.patch.f36ffa86463a@nixpkgs.nixlore.dev>
In-Reply-To: <382012@nixpkgs.nixlore.dev>
References: <382012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382012/commits/f36ffa86463ade1cd13e24cc0f35ba0d9b8a6fb7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apprun-cli/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ap/apprun-cli/package.nix

diff --git a/pkgs/by-name/ap/apprun-cli/package.nix b/pkgs/by-name/ap/apprun-cli/package.nix
new file mode 100644
index 000000000000..1f2d7f5ced4e
--- /dev/null
+++ b/pkgs/by-name/ap/apprun-cli/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "apprun-cli";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "fujiwara";
+    repo = "apprun-cli";
+    tag = "v${version}";
+    hash = "sha256-SvFShjAHjIKhz/YolgmFeaAxflh3FRPEZDx57+AtXeQ=";
+  };
+
+  vendorHash = "sha256-pz97Eihc/6b2J+JuEZJQoqBkKtf1J5XbSFMQa1CJrRo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for sakura AppRun";
+    homepage = "https://github.com/fujiwara/apprun-cli";
+    changelog = "https://github.com/fujiwara/apprun-cli/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+    mainProgram = "apprun-cli";
+  };
+}
