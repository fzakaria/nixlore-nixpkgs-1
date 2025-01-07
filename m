From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] openbsd.shutdown: init
Date: Tue, 07 Jan 2025 06:32:14 +0000
Message-ID: <371699.patch.b5cacdcc0e4e@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/b5cacdcc0e4e39cffeaf10f0664ebd93ae12a652
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
new file mode 100644
index 000000000000..15c602455866
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
@@ -0,0 +1,8 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/shutdown";
+
+  preBuild = ''
+    sed -i 's/4550/0550/' Makefile
+  '';
+}
