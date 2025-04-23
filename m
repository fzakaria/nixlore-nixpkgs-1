From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] SDL2_classic_image: init at 2.8.5
Date: Wed, 23 Apr 2025 19:17:15 +0000
Message-ID: <401206.patch.a3524c32f76b@nixpkgs.nixlore.dev>
In-Reply-To: <401206@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206/commits/a3524c32f76b906d3d0089ecd3bca5cd420c6af8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic_image/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/sd/SDL2_classic_image/package.nix

diff --git a/pkgs/by-name/sd/SDL2_classic_image/package.nix b/pkgs/by-name/sd/SDL2_classic_image/package.nix
new file mode 100644
index 000000000000..6a6f58fc573a
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2_classic_image/package.nix
@@ -0,0 +1,13 @@
+{
+  SDL2_image,
+  SDL2_classic,
+  enableSTB ? true,
+}:
+
+(SDL2_image.override {
+  SDL2 = SDL2_classic;
+  inherit enableSTB;
+}).overrideAttrs
+  {
+    pname = "SDL2_classic_image";
+  }
