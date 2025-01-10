From: "body20002" <body20002.test@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Fri, 10 Jan 2025 01:15:12 +0000
Message-ID: <372528.patch.7b9624b97941@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528/commits/7b9624b979415853b5b0fe529272081509a72446
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../package.nix                               | 53 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a3cc89d57ed7..5af9ce59ca1b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3164,6 +3164,12 @@
     githubId = 17880;
     name = "Bodil Stokke";
   };
+  body20002 = {
+    email = "body20002.test@gmail.com";
+    github = "body20002";
+    githubId = 33910565;
+    name = "Abdallah Gamal";
+  };
   boj = {
     email = "brian@uncannyworks.com";
     github = "boj";
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
new file mode 100644
index 000000000000..ca51d0a81b05
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, fetchgit
+, lib
+, xdg-desktop-portal
+, ninja
+, meson
+, pkg-config
+, inih
+, systemd
+, scdoc
+, pipewire
+, wayland
+, wayland-protocols
+, libgbm
+, wayland-scanner
+,
+}:
+stdenv.mkDerivation {
+  pname = "xdg-desktop-portal-termfilechooser";
+  version = "0.4.0";
+
+  src = fetchgit {
+    url =
+      "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser.git";
+    rev = "a0b20c06e3d45cf57218c03fce1111671a617312";
+    hash = "sha256-MOS2dS2PeH5O0FKxZfcJUAmCViOngXHZCyjRmwAqzqE=";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
+
+  buildInputs = [
+    xdg-desktop-portal
+    inih
+    systemd
+    pipewire
+    wayland
+    wayland-protocols
+    libgbm
+  ];
+
+  mesonFlags = [ "-Dsd-bus-provider=libsystemd" ];
+
+  meta = with lib; {
+    description =
+      "xdg-desktop-portal backend for choosing files with your favorite file chooser";
+    homepage =
+      "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ body20002 ];
+    mainProgram = "xdg-desktop-portal-termfilechooser";
+  };
+}
