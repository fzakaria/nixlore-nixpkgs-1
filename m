From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/72] freebsd.iconv: init
Date: Sun, 17 Mar 2024 07:48:18 +0000
Message-ID: <296581.patch.b2557e406e9d@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/b2557e406e9d7e9b9d40e4daeee50541336b9b7a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/by-name/iconv.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/iconv.nix

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/iconv.nix b/pkgs/os-specific/bsd/freebsd/by-name/iconv.nix
new file mode 100644
index 000000000000..33a20b43f141
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/iconv.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, libcapsicum, libcasper }:
+mkDerivation {
+  path = "usr.bin/iconv";
+  buildInputs = [libcapsicum libcasper];
+
+  clangFixup = true;
+}
