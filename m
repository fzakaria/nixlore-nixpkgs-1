From: "Pasquale Di Maria" <p.dimaria@onetcall.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sefenbu: init at unstable-2025-04-24
Date: Thu, 24 Apr 2025 21:50:19 +0000
Message-ID: <401568.patch.d285eea4e0d8@nixpkgs.nixlore.dev>
In-Reply-To: <401568@nixpkgs.nixlore.dev>
References: <401568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401568/commits/d285eea4e0d88759cbfa07c258a5ce2caee8f53a
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sefenbu/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/se/sefenbu/package.nix

diff --git a/pkgs/by-name/se/sefenbu/package.nix b/pkgs/by-name/se/sefenbu/package.nix
new file mode 100644
index 000000000000..7e46881c5d69
--- /dev/null
+++ b/pkgs/by-name/se/sefenbu/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+  alsa-lib,
+  udev,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "sefenbu";
+  version = "unstable-2025-04-24";
+
+  src = fetchFromGitHub {
+    owner = "xiaoshihou514";
+    repo = "sefenbu";
+    rev = "6c7b95fdd58ad6e94352256a9499242126816516";
+    hash = "sha256-K05+JruONbYnJwhsB9k61wzQgQDOeMAZrNHrgAUDXlk=";
+  };
+
+  cargoHash = "sha256-TiaN8qasK40c/3t3R9RKubJ2WFEEwcS5fGMiFmeVF80=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    wayland
+    alsa-lib
+    udev
+  ];
+
+  meta = {
+    description = "Visualizes color distribution for an image";
+    homepage = "https://github.com/xiaoshihou514/sefenbu";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pasqui23 ];
+    mainProgram = "sefenbu";
+  };
+}
