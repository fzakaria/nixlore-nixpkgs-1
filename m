From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cef-binary: init
Date: Wed, 09 Apr 2025 19:23:25 +0000
Message-ID: <397452.patch.8a3d09577ca2@nixpkgs.nixlore.dev>
In-Reply-To: <397452@nixpkgs.nixlore.dev>
References: <397452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397452/commits/8a3d09577ca280cee0a4ac1bdf9e916bf7f5293d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ce/cef-binary/package.nix

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
new file mode 100644
index 000000000000..060e935cfe88
--- /dev/null
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -0,0 +1,15 @@
+{
+  libcef,
+}:
+
+libcef.overrideAttrs (oldAttrs: {
+  pname = "cef-binary";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r .. $out
+
+    runHook postInstall
+  '';
+})
