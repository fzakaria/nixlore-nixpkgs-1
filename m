From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opkssh: init at 0.3.0
Date: Tue, 25 Mar 2025 20:07:16 +0000
Message-ID: <393188.patch.f9aaabf8ad25@nixpkgs.nixlore.dev>
In-Reply-To: <393188@nixpkgs.nixlore.dev>
References: <393188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393188/commits/f9aaabf8ad25d6748bd4746efdc037449f52932b
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opkssh/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/op/opkssh/package.nix

diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
new file mode 100644
index 000000000000..9a0e842437d1
--- /dev/null
+++ b/pkgs/by-name/op/opkssh/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "opkssh";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "openpubkey";
+    repo = "opkssh";
+    tag = "v${version}";
+    hash = "sha256-RtTo/wj4v+jtJ4xZJD0YunKtxT7zZ1esgJOSEtxnLOg=";
+  };
+
+  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
+
+  ldflags = [ "-X main.Version=${version}" ];
+
+  meta = {
+    description = "Enables SSH to be used with OpenID Connect";
+    homepage = "https://github.com/openpubkey/opkssh";
+    changelog = "https://github.com/openpubkey/opkssh/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sarcasticadmin ];
+    mainProgram = "opkssh";
+  };
+}
