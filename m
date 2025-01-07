From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] openbsd.login_passwd: init
Date: Tue, 07 Jan 2025 06:32:25 +0000
Message-ID: <371699.patch.5c8d4f083908@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/5c8d4f083908736c6172c542b4f3e5f18b7f4d96
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
new file mode 100644
index 000000000000..20a37e33a4ab
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
@@ -0,0 +1,10 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "libexec/login_passwd";
+
+  postPatch = ''
+    sed -i 's/4555/0555/' $BSDSRCDIR/libexec/login_passwd/Makefile
+  '';
+}
