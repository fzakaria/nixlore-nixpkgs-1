From: "Demine0" <demine0@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kew: init at 1.5.2
Date: Mon, 13 Nov 2023 14:21:19 +0000
Message-ID: <267222.patch.4561fb3d15f7@nixpkgs.nixlore.dev>
In-Reply-To: <267222@nixpkgs.nixlore.dev>
References: <267222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267222/commits/4561fb3d15f712857c45fb1d48ae41b0fd5ccd69
X-GitHub-Login: Demine0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ke/kew/package.nix

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
new file mode 100644
index 000000000000..c302f5e6e56e
--- /dev/null
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, ffmpeg
+, fftwFloat
+, chafa
+, freeimage
+, glib
+, pkg-config
+}:
+
+stdenv.mkDerivation {
+  pname = "kew";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "ravachol";
+    repo = "kew";
+    rev = "v1.5.2";
+    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ ffmpeg freeimage fftwFloat.dev chafa glib.dev ];
+
+  installFlags = [
+    "MAN_DIR=${placeholder "out"}/share/man"
+    "PREFIX=${placeholder "out"}/bin"
+  ];
+
+  meta = {
+    description = "kew is a command-line music player for Linux.";
+    homepage = "https://github.com/ravachol/kew";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ demine ];
+  };
+}
