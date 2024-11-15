From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scooter: init at 0.1.1
Date: Fri, 15 Nov 2024 23:22:34 +0000
Message-ID: <356310.patch.66e0880262af@nixpkgs.nixlore.dev>
In-Reply-To: <356310@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310/commits/66e0880262af2092b61ee4193f1defeed1081a6e
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scooter/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sc/scooter/package.nix

diff --git a/pkgs/by-name/sc/scooter/package.nix b/pkgs/by-name/sc/scooter/package.nix
new file mode 100644
index 000000000000..dfbaa446ab3e
--- /dev/null
+++ b/pkgs/by-name/sc/scooter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "scooter";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "thomasschafer";
+    repo = "scooter";
+    rev = "v${version}";
+    hash = "sha256-5YosLJHfrXv6ev7r0gAW5bzkSIwIBUj/Fl3+tklTKQo=";
+  };
+
+  cargoHash = "sha256-GY52JN07igDJVuKXR9iIqNj1obhPs70dOmU1wGy8ZrI";
+
+  meta = {
+    description = "Interactive find and replace in the terminal";
+    homepage = "https://github.com/thomasschafer/scooter";
+    changelog = "https://github.com/thomasschafer/scooter/commits/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felixzieger ];
+    mainProgram = "scooter";
+  };
+}
