From: "Demine0" <demine0@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: init at 1.5.2
Date: Mon, 13 Nov 2023 15:13:12 +0000
Message-ID: <267234.patch.d9de3b491ff8@nixpkgs.nixlore.dev>
In-Reply-To: <267234@nixpkgs.nixlore.dev>
References: <267234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267234/commits/d9de3b491ff8dc14ececefbdd4937b21e219c702
X-GitHub-Login: Demine0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 39 +++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ke/kew/package.nix

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
new file mode 100644
index 000000000000..54f3f6717bd3
--- /dev/null
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -0,0 +1,39 @@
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
+stdenv.mkDerivation rec {
+  pname = "kew";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "ravachol";
+    repo = "kew";
+    rev = "v${version}";
+    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ ffmpeg freeimage fftwFloat chafa glib ];
+
+  installFlags = [
+    "MAN_DIR=${placeholder "out"}/share/man"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    description = "A command-line music player for Linux";
+    homepage = "https://github.com/ravachol/kew";
+    platforms = platforms.linux;
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ demine ];
+    mainProgram = "kew";
+  };
+}
