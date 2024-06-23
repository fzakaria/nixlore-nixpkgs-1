From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] xorgproto: disable pie hardening flag on darwin
Date: Sun, 23 Jun 2024 16:13:29 +0000
Message-ID: <321994.patch.56cae40be125@nixpkgs.nixlore.dev>
In-Reply-To: <321994@nixpkgs.nixlore.dev>
References: <321994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321994/commits/56cae40be1253c19d7f79d9ec3a5f6ef3455f8f3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index cd7e116c17d5..c08c4fa578a7 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -728,6 +728,10 @@ self: super:
     # adds support for printproto needed for libXp
     mesonFlags = [ "-Dlegacy=true" ];
 
+    hardeningDisable = lib.optionals stdenv.isDarwin [
+      "pie"
+    ];
+
     patches = [
       (fetchpatch {
         url = "https://aur.archlinux.org/cgit/aur.git/plain/meson.patch?h=mingw-w64-xorgproto&id=7b817efc3144a50e6766817c4ca7242f8ce49307";
