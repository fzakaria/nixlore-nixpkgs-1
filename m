From: "hauskens" <hauskens-git@disp.lease>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acr-cli: init at 0.14
Date: Wed, 27 Nov 2024 06:46:59 +0000
Message-ID: <359508.patch.2432cb68e4a8@nixpkgs.nixlore.dev>
In-Reply-To: <359508@nixpkgs.nixlore.dev>
References: <359508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359508/commits/2432cb68e4a80017a3430a60f5e4b212b5ae2385
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acr-cli/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ac/acr-cli/package.nix

diff --git a/pkgs/by-name/ac/acr-cli/package.nix b/pkgs/by-name/ac/acr-cli/package.nix
new file mode 100644
index 000000000000..51df14afc5a9
--- /dev/null
+++ b/pkgs/by-name/ac/acr-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  nix-update-script,
+  acr-cli,
+}:
+buildGoModule rec {
+  pname = "acr-cli";
+  version = "0.14";
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "acr-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-h4vRtxAu/ggEu5HuzaiEoLslOyAXP1rMI1/ua9YARug=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/Azure/acr-cli/version.Version=${version}"
+    "-X=github.com/Azure/acr-cli/version.Revision=${src.rev}"
+  ];
+
+  executable = [ "acr" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = acr-cli;
+    command = "acr version";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command Line Tool for interacting with Azure Container Registry Images";
+    homepage = "https://github.com/Azure/acr-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hausken ];
+    mainProgram = "acr-cli";
+  };
+}
