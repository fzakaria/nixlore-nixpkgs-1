From: "Bruno Paz" <184563+brpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container-structure-test: init at 1.17.0
Date: Sun, 28 Apr 2024 13:24:35 +0000
Message-ID: <307465.patch.739be11f392a@nixpkgs.nixlore.dev>
In-Reply-To: <307465@nixpkgs.nixlore.dev>
References: <307465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307465/commits/739be11f392a4b4ba54381305be27dbac3806155
X-GitHub-Login: brpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/container-structure-test/package.nix   | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/co/container-structure-test/package.nix

diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
new file mode 100644
index 000000000000..4f9907fa87d6
--- /dev/null
+++ b/pkgs/by-name/co/container-structure-test/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGo122Module,
+  fetchFromGitHub,
+  testers,
+  container-structure-test
+}:
+
+buildGo122Module rec {
+  pname = "container-structure-test";
+  version = "1.17.0";
+
+  src = fetchFromGitHub {
+    owner = "GoogleContainerTools";
+    repo = "container-structure-test";
+    rev = "v${version}";
+    hash = "sha256-YUI5HP8u91xmYkFMdSIuwAVMVPTagEhNmoPOLpi2/Fk=";
+  };
+
+  subPackages = [ "cmd/container-structure-test" ];
+
+  vendorHash = "sha256-2D4iqNbcaYyPiYugc+1W2aBvje2aODxe21E/mlYTmr0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/GoogleContainerTools/container-structure-test/pkg/version.version=${version}"
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = container-structure-test;
+    };
+  };
+
+  meta = with lib; {
+    description = "The Container Structure Tests provide a powerful framework to validate the structure of a container image.";
+    homepage = "https://github.com/GoogleContainerTools/container-structure-test";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ brpaz ];
+    mainProgram = "container-structure-test";
+  };
+}
