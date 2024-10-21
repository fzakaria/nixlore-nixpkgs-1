From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albedo: init at 0.0.16
Date: Mon, 21 Oct 2024 15:25:33 +0000
Message-ID: <350264.patch.72868d9a3052@nixpkgs.nixlore.dev>
In-Reply-To: <350264@nixpkgs.nixlore.dev>
References: <350264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350264/commits/72868d9a305226d0bffefed98d728768b3f72243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTP reflector and black hole

https://github.com/coreruleset/albedo
---
 pkgs/by-name/al/albedo/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/al/albedo/package.nix

diff --git a/pkgs/by-name/al/albedo/package.nix b/pkgs/by-name/al/albedo/package.nix
new file mode 100644
index 000000000000..7b63f9e7040f
--- /dev/null
+++ b/pkgs/by-name/al/albedo/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "albedo";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "coreruleset";
+    repo = "albedo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HMW0SIcPDCy2QNfxpMke+/d1XCNpyx6RL6RCZAmU+WE=";
+  };
+
+  vendorHash = "sha256-3YBcu/GEonEoORbB7x6YGpIl7kEzUQ9PAZNFB8NKb+c=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "HTTP reflector and black hole";
+    homepage = "https://github.com/coreruleset/albedo";
+    changelog = "https://github.com/coreruleset/albedo/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "albedo";
+  };
+}
