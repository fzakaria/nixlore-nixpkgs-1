From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash: reinit at 1.18.0
Date: Wed, 18 Sep 2024 03:54:38 +0000
Message-ID: <342715.patch.afbc104f0904@nixpkgs.nixlore.dev>
In-Reply-To: <342715@nixpkgs.nixlore.dev>
References: <342715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342715/commits/afbc104f090478930f40b1befedab01f6c3a6132
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/cl/clash/package.nix

diff --git a/pkgs/by-name/cl/clash/package.nix b/pkgs/by-name/cl/clash/package.nix
new file mode 100644
index 000000000000..118036a72f79
--- /dev/null
+++ b/pkgs/by-name/cl/clash/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  testers,
+  clash,
+}:
+
+buildGoModule rec {
+  pname = "clash";
+  version = "1.18.0";
+
+  # Canonical upstream has been removed.
+  src = fetchFromGitHub {
+    owner = "aaronjheng";
+    repo = "clash";
+    rev = "v${version}";
+    hash = "sha256-LqjSPlPkR5sB4Z1pmpdE9r66NN7pwgE9GK4r1zSFlxs=";
+  };
+
+  vendorHash = "sha256-EWAbEFYr15RiJk9IXF6KaaX4GaSCa6E4+8rKL4/XG8Y=";
+
+  subPackages = [ "." ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/Dreamacro/clash/constant.Version=${version}"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = clash;
+    command = "clash -v";
+  };
+
+  meta = {
+    description = "Rule-based tunnel in Go";
+    homepage = "https://github.com/Dreamacro/clash";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "clash";
+  };
+}
