From: "Alexis Destrez" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goverter: init at 1.7.0
Date: Mon, 20 Jan 2025 19:31:23 +0000
Message-ID: <375368.patch.79ecd7eca4a7@nixpkgs.nixlore.dev>
In-Reply-To: <375368@nixpkgs.nixlore.dev>
References: <375368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375368/commits/79ecd7eca4a732598a3e427ecfbb008fda2e17f0
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverter/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/go/goverter/package.nix

diff --git a/pkgs/by-name/go/goverter/package.nix b/pkgs/by-name/go/goverter/package.nix
new file mode 100644
index 000000000000..073aed4a0813
--- /dev/null
+++ b/pkgs/by-name/go/goverter/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "goverter";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "jmattheis";
+    repo = "goverter";
+    tag = "v${version}";
+    hash = "sha256-VgwmnB6FP7hlUrZpKun38T4K2YSDl9yYuMjdzsEhCF4=";
+  };
+
+  vendorHash = "sha256-uQ1qKZLRwsgXKqSAERSqf+1cYKp6MTeVbfGs+qcdakE=";
+
+  subPackages = [ "cmd/goverter" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate type-safe Go converters by defining function signatures.";
+    homepage = "https://github.com/jmattheis/goverter";
+    changelog = "https://goverter.jmattheis.de/changelog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ krostar ];
+    mainProgram = "goverter";
+  };
+}
