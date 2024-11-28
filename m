From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certstream-server-go: init at 1.7.0
Date: Thu, 28 Nov 2024 06:10:32 +0000
Message-ID: <359739.patch.30a7706904f7@nixpkgs.nixlore.dev>
In-Reply-To: <359739@nixpkgs.nixlore.dev>
References: <359739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359739/commits/30a7706904f750fbeba4bef79e2217725de770e1
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ce/certstream-server-go/package.nix       | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ce/certstream-server-go/package.nix

diff --git a/pkgs/by-name/ce/certstream-server-go/package.nix b/pkgs/by-name/ce/certstream-server-go/package.nix
new file mode 100644
index 000000000000..a6fac3934297
--- /dev/null
+++ b/pkgs/by-name/ce/certstream-server-go/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "certstream-server-go";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "d-Rickyy-b";
+    repo = "certstream-server-go";
+    tag = "v${version}";
+    hash = "sha256-iA4kwhGvAkRL0cMCfo0mdQYUZbWk3Y8xdb7jjjTaRFM=";
+  };
+
+  vendorHash = "sha256-S5uF+i5Qsgi3M7B7LbO7CDO2GkWXn4X8wK/hgSSedHo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Drop-in replacement in Golang for the certstream server by Calidog";
+    homepage = "https://github.com/d-Rickyy-b/certstream-server-go";
+    changelog = "https://github.com/d-Rickyy-b/certstream-server-go/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ x123 ];
+    mainProgram = "certstream-server-go";
+  };
+}
