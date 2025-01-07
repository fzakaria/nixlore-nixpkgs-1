From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] openbsd.getent: init, set as default on OpenBSD
Date: Tue, 07 Jan 2025 06:32:13 +0000
Message-ID: <371699.patch.6560f2359d6e@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/6560f2359d6ee05369d12a6c389b5141ad8ad202
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/getent.nix | 1 +
 pkgs/top-level/unixtools.nix                 | 1 +
 2 files changed, 2 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/getent.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
new file mode 100644
index 000000000000..4d812f506b4d
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
@@ -0,0 +1 @@
+{ mkDerivation }: mkDerivation { path = "usr.bin/getent"; }
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 93bb34bba20d..ad308da838b7 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -88,6 +88,7 @@ let
               else pkgs.netbsd.getent;
       darwin = pkgs.netbsd.getent;
       freebsd = pkgs.freebsd.getent;
+      openbsd = pkgs.openbsd.getent;
     };
     getopt = {
       linux = pkgs.util-linux;
