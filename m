From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-play: init at 1.5.8
Date: Fri, 18 Oct 2024 20:39:40 +0000
Message-ID: <349627.patch.942de9aafb51@nixpkgs.nixlore.dev>
In-Reply-To: <349627@nixpkgs.nixlore.dev>
References: <349627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349627/commits/942de9aafb51f31f63f9512d77208b3a76ad87bd
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-play/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/go/google-play/package.nix

diff --git a/pkgs/by-name/go/google-play/package.nix b/pkgs/by-name/go/google-play/package.nix
new file mode 100644
index 000000000000..4dece9445825
--- /dev/null
+++ b/pkgs/by-name/go/google-play/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "google-play";
+  version = "1.5.8";
+
+  src = fetchFromGitHub {
+    owner = "3052";
+    repo = "google";
+    rev = "v${version}";
+    hash = "sha256-viAqy/vFbkzW45oCUd3kvkR/8BzPYe/XdPJEpeSmcY0=";
+  };
+
+  subPackages = [
+    "internal/play"
+    "internal/badging"
+  ];
+
+  vendorHash = "sha256-C04/LcTcXaVzl74cTJBIZT+1mBw+cmOT8TllWIm4Jt4=";
+
+  meta = {
+    description = "CLI app to download APK from Google Play or send API requests";
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    # https://polyformproject.org/licenses/noncommercial/1.0.0
+    license = lib.licenses.unfree;
+    homepage = "https://github.com/3052/google";
+    mainProgram = "play";
+    platforms = lib.platforms.unix;
+  };
+}
