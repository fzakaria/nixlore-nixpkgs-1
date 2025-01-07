From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] openbsd.vmstat: init
Date: Tue, 07 Jan 2025 06:32:44 +0000
Message-ID: <371699.patch.a62ed0e93d03@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/a62ed0e93d038057c2f865f411321a535a64d98a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
new file mode 100644
index 000000000000..bc654ad650e6
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, libkvm }:
+mkDerivation {
+  path = "usr.bin/vmstat";
+
+  buildInputs = [ libkvm ];
+  postPatch = ''
+    sed -i /DPADD/d $BSDSRCDIR/usr.bin/vmstat/Makefile
+  '';
+}
