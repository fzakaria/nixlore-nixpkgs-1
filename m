From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restman: init at 0.3
Date: Thu, 21 Dec 2023 12:32:45 +0000
Message-ID: <275812.patch.67d1c98c12dd@nixpkgs.nixlore.dev>
In-Reply-To: <275812@nixpkgs.nixlore.dev>
References: <275812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275812/commits/67d1c98c12dde5df544595a4850748f11b7dc43a
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restman/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/re/restman/package.nix

diff --git a/pkgs/by-name/re/restman/package.nix b/pkgs/by-name/re/restman/package.nix
new file mode 100644
index 000000000000..e36aa81cf31c
--- /dev/null
+++ b/pkgs/by-name/re/restman/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  testers,
+  restman,
+}:
+
+buildGoModule rec {
+  pname = "restman";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    repo = "restman";
+    owner = "jackMort";
+    rev = "v${version}";
+    hash = "sha256-KN3iahDdPSHPnGEacsmaVMRNI3mV9qrH3HyJOTtB2hA=";
+  };
+
+  vendorHash = "sha256-hXd7E6yowuY3+ZpGyCzlcqwFqFrQzXBWYRMjsrxBlwI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  doInstallCheck = true;
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = restman;
+      version = "restman version ${version}";
+      command = "restman --version";
+    };
+  };
+
+  meta = {
+    description = "CLI for streamlined RESTful API testing and management";
+    homepage = "https://github.com/jackMort/Restman";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "restman";
+  };
+}
