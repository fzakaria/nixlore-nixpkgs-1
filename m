From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacectl: init at 1.0.1
Date: Sat, 06 Jul 2024 12:40:31 +0000
Message-ID: <325033.patch.0613c3f1cbaf@nixpkgs.nixlore.dev>
In-Reply-To: <325033@nixpkgs.nixlore.dev>
References: <325033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325033/commits/0613c3f1cbafe410ff0ce6781e31baa58196ad2b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacectl/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sp/spacectl/package.nix

diff --git a/pkgs/by-name/sp/spacectl/package.nix b/pkgs/by-name/sp/spacectl/package.nix
new file mode 100644
index 000000000000..7afba8a8abd7
--- /dev/null
+++ b/pkgs/by-name/sp/spacectl/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "spacectl";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "spacelift-io";
+    repo = "spacectl";
+    rev = "v${version}";
+    hash = "sha256-w49nsPzEWfYeYxWNOl4VrWdQvL3zGafLxL5kUH4YaqM=";
+  };
+
+  vendorHash = "sha256-hVAQaM8Xank+l283D1Tq9TA/yiOiLGO7/3IyZkXj15Q=";
+
+  meta = {
+    homepage = "https://github.com/spacelift-io/spacectl";
+    description = "Spacelift client and CLI";
+    changelog = "https://github.com/spacelift-io/spacectl/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "spacectl";
+  };
+}
