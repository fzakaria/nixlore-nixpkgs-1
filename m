From: "Mikhail Klementev" <root@dumpstack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dry: init at 0.11.2
Date: Sun, 27 Oct 2024 06:27:40 +0000
Message-ID: <351578.patch.f5d1d1ddfd25@nixpkgs.nixlore.dev>
In-Reply-To: <351578@nixpkgs.nixlore.dev>
References: <351578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351578/commits/f5d1d1ddfd258be4ed4d8d93ff78001cecf4fc53
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dry/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/dr/dry/package.nix

diff --git a/pkgs/by-name/dr/dry/package.nix b/pkgs/by-name/dr/dry/package.nix
new file mode 100644
index 000000000000..d92189012dc1
--- /dev/null
+++ b/pkgs/by-name/dr/dry/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "dry";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "moncho";
+    repo = "dry";
+    rev = "v${version}";
+    hash = "sha256-JGtPX6BrB3q2EQyF6x2A5Wsn5DudOSVt3IxBAjjwlC8=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-AduDbBpCoW7GmYrBPpL7wyLvwoez81qP/+mllgoHInY=";
+
+  meta = {
+    description = "Terminal application to manage Docker and Docker Swarm";
+    homepage = "https://moncho.github.io/dry/";
+    changelog = "https://github.com/moncho/dry/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dump_stack ];
+    mainProgram = "dry";
+  };
+}
