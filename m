From: "JetHair" <jethair@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootdev: init at 1.19.0
Date: Thu, 24 Apr 2025 10:21:24 +0000
Message-ID: <401390.patch.f479c94341dc@nixpkgs.nixlore.dev>
In-Reply-To: <401390@nixpkgs.nixlore.dev>
References: <401390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401390/commits/f479c94341dcc2aaebebf62707081db54ba57040
X-GitHub-Login: JetHair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootdev/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootdev/package.nix

diff --git a/pkgs/by-name/bo/bootdev/package.nix b/pkgs/by-name/bo/bootdev/package.nix
new file mode 100644
index 000000000000..405161b3bd8f
--- /dev/null
+++ b/pkgs/by-name/bo/bootdev/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "bootdev";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "bootdotdev";
+    repo = "bootdev";
+    rev = "v${version}";
+    hash = "sha256-5S4XjqajX1Y9XKxfWFDeFVC2d14/C9fo6zytbwXuW7E=";
+  };
+
+  vendorHash = "sha256-jhRoPXgfntDauInD+F7koCaJlX4XDj+jQSe/uEEYIMM=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = {
+    description = "A CLI used to complete coding challenges and lessons on Boot.dev";
+    homepage = "https://github.com/bootdotdev/bootdev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ JetHair ];
+    mainProgram = "bootdev";
+  };
+}
