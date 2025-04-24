From: "JetHair" <jethair@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootdev: init at 1.19.0
Date: Thu, 24 Apr 2025 09:12:29 +0000
Message-ID: <401361.patch.936d80a541a5@nixpkgs.nixlore.dev>
In-Reply-To: <401361@nixpkgs.nixlore.dev>
References: <401361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401361/commits/936d80a541a5532bd4289e0e76d97d3bfd90143a
X-GitHub-Login: JetHair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootdev/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootdev/package.nix

diff --git a/pkgs/by-name/bo/bootdev/package.nix b/pkgs/by-name/bo/bootdev/package.nix
new file mode 100644
index 000000000000..c81d33ef8985
--- /dev/null
+++ b/pkgs/by-name/bo/bootdev/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+,
+}:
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
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A CLI used to complete coding challenges and lessons on Boot.dev";
+    homepage = "https://github.com/bootdotdev/bootdev";
+    license = with licenses; [
+      mit
+    ];
+    maintainers = with maintainers; [ jethair ];
+    mainProgram = "bootdev";
+  };
+}
