From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] catspeak: init at 0.4.0
Date: Wed, 07 May 2025 14:01:36 +0000
Message-ID: <404932.patch.3c448dd9d167@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932/commits/3c448dd9d16795c389da990f5c204caf617bfd15
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catspeak/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ca/catspeak/package.nix

diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
new file mode 100644
index 000000000000..d0f316a5c523
--- /dev/null
+++ b/pkgs/by-name/ca/catspeak/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "catspeak";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "SchweGELBin";
+    repo = "catspeak";
+    tag = "v${version}";
+    hash = "sha256-2NYYnhIsfE889fvbTimPVTy6dCR+i/1WaGT4Dhfuyno=";
+  };
+
+  cargoHash = "sha256-8PATds7OaD7/8FQ6XDKrCMdTcpZwi453UYq9dX/sSBk=";
+
+  meta = with lib; {
+    description = "A cowsay like program of a speaking cat, written in rust.";
+    homepage = "https://github.com/SchweGELBin/catspeak";
+    changelog = "https://github.com/SchweGELBin/catspeak/blob/main/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SchweGELBin ];
+  };
+}
