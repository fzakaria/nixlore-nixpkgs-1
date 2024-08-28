From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libglcapsule: init
Date: Wed, 28 Aug 2024 18:23:41 +0000
Message-ID: <337995.patch.73ddee1ae457@nixpkgs.nixlore.dev>
In-Reply-To: <337995@nixpkgs.nixlore.dev>
References: <337995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337995/commits/73ddee1ae4574a404632ee0b20fa2d99917ef94e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglcapsule/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/li/libglcapsule/package.nix

diff --git a/pkgs/by-name/li/libglcapsule/package.nix b/pkgs/by-name/li/libglcapsule/package.nix
new file mode 100644
index 000000000000..057b6b8540d4
--- /dev/null
+++ b/pkgs/by-name/li/libglcapsule/package.nix
@@ -0,0 +1,14 @@
+{
+  lib,
+  mkCapsule,
+  libglvnd,
+}:
+
+mkCapsule {
+  pname = "libglcapsule";
+  dependencies = [ libglvnd ];
+  objects = [ "libGL.so" "libEGL.so" "libGLESv1_CM.so" "libGLESv2.so" "libGLX.so" "libOpenGL.so" ];
+  meta = {
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
