From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimoire: init at 0.1.0
Date: Tue, 15 Oct 2024 21:38:58 +0000
Message-ID: <348894.patch.01623d6e8037@nixpkgs.nixlore.dev>
In-Reply-To: <348894@nixpkgs.nixlore.dev>
References: <348894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348894/commits/01623d6e8037271eec4b045319c8aef5af68b2c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to generate datasets of cloud audit logs for common attacks

https://github.com/DataDog/grimoire
---
 pkgs/by-name/gr/grimoire/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gr/grimoire/package.nix

diff --git a/pkgs/by-name/gr/grimoire/package.nix b/pkgs/by-name/gr/grimoire/package.nix
new file mode 100644
index 000000000000..c17abb54ede2
--- /dev/null
+++ b/pkgs/by-name/gr/grimoire/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "grimoire";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "grimoire";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-V6j6PBoZqTvGfYSbpxd0vOyTb/i2EV8pDVSuZeq1s5o=";
+  };
+
+  vendorHash = "sha256-K1kVXSfIjBpuJ7TyTCtaWj6jWRXPQdBvUlf5LC60tj0=";
+
+  subPackages = [ "cmd/grimoire/" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool to generate datasets of cloud audit logs for common attacks";
+    homepage = "https://github.com/DataDog/grimoire";
+    changelog = "https://github.com/DataDog/grimoire/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "grimoire";
+  };
+}
