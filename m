From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub2_coreboot: init wrapper package
Date: Sat, 04 Nov 2023 09:31:51 +0000
Message-ID: <265418.patch.7e46c4811ea5@nixpkgs.nixlore.dev>
In-Reply-To: <265418@nixpkgs.nixlore.dev>
References: <265418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265418/commits/7e46c4811ea506c3c4a75c39ac40c041720edef0
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grub2_coreboot/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/gr/grub2_coreboot/package.nix

diff --git a/pkgs/by-name/gr/grub2_coreboot/package.nix b/pkgs/by-name/gr/grub2_coreboot/package.nix
new file mode 100644
index 000000000000..0328ca84997e
--- /dev/null
+++ b/pkgs/by-name/gr/grub2_coreboot/package.nix
@@ -0,0 +1,11 @@
+{
+  grub2,
+  ...
+}@args:
+
+grub2.override (
+  {
+    corebootSupport = true;
+  }
+  // removeAttrs args [ "grub2" ]
+)
