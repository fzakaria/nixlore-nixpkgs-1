From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msnake: init at 0.1.1-unstable-2020-02-01
Date: Sun, 09 Feb 2025 17:45:39 +0000
Message-ID: <380682.patch.44f6a48030bb@nixpkgs.nixlore.dev>
In-Reply-To: <380682@nixpkgs.nixlore.dev>
References: <380682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380682/commits/44f6a48030bb51491860cc88aed46aadf94c31cd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ms/msnake/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ms/msnake/package.nix

diff --git a/pkgs/by-name/ms/msnake/package.nix b/pkgs/by-name/ms/msnake/package.nix
new file mode 100644
index 000000000000..430fb2553639
--- /dev/null
+++ b/pkgs/by-name/ms/msnake/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "msnake";
+  # last release tag was 13 years ago
+  version = "0.1.1-unstable-2020-02-01";
+
+  src = fetchFromGitHub {
+    owner = "mogria";
+    repo = "msnake";
+    rev = "830967fc8195216120fedcac1574113b367a0f9a";
+    hash = "sha256-5q3yT7amPF+SSvO6/eUU7IiK0k6f3nme9YYBUobSuuo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  meta = {
+    description = "Multiplatform command line snake game";
+    homepage = "https://github.com/mogria/msnake";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "msnake";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
