From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixops-dns: relocate to pkgs/by-name
Date: Wed, 25 Oct 2023 09:29:49 +0000
Message-ID: <263308.patch.b3a60e3705cb@nixpkgs.nixlore.dev>
In-Reply-To: <263308@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308/commits/b3a60e3705cb65be00d058f6ffec7e0b5d93c354
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the nixops directory is going away.
---
 pkgs/by-name/ni/nixops-dns/deps.nix           | 20 +++++++++++++++
 pkgs/by-name/ni/nixops-dns/package.nix        | 25 +++++++++++++++++++
 pkgs/tools/package-management/nixops/deps.nix | 20 ---------------
 .../package-management/nixops/nixops-dns.nix  | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixops-dns/deps.nix
 create mode 100644 pkgs/by-name/ni/nixops-dns/package.nix
 delete mode 100644 pkgs/tools/package-management/nixops/deps.nix
 delete mode 100644 pkgs/tools/package-management/nixops/nixops-dns.nix

diff --git a/pkgs/by-name/ni/nixops-dns/deps.nix b/pkgs/by-name/ni/nixops-dns/deps.nix
new file mode 100644
index 000000000000..7da38f83e7fe
--- /dev/null
+++ b/pkgs/by-name/ni/nixops-dns/deps.nix
@@ -0,0 +1,20 @@
+[
+  {
+    goPackagePath = "github.com/mattn/go-sqlite3";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-sqlite3";
+      rev = "b4142c444a8941d0d92b0b7103a24df9cd815e42";
+      sha256 = "0xq2y4am8dz9w9aaq24s1npg1sn8pf2gn4nki73ylz2fpjwq9vla";
+    };
+  }
+  {
+    goPackagePath = "github.com/miekg/dns";
+    fetch = {
+      type = "git";
+      url = "https://github.com/miekg/dns";
+      rev = "75229eecb7af00b2736e93b779a78429dcb19472";
+      sha256 = "1vsjy07kkyx11iz4qsihhykac3ddq3ywdgv6bwrv407504f7x6wl";
+    };
+  }
+]
diff --git a/pkgs/by-name/ni/nixops-dns/package.nix b/pkgs/by-name/ni/nixops-dns/package.nix
new file mode 100644
index 000000000000..cf633a65ca53
--- /dev/null
+++ b/pkgs/by-name/ni/nixops-dns/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildGoPackage
+, fetchFromGitHub }:
+
+buildGoPackage rec {
+  pname = "nixops-dns";
+  version = "1.0";
+
+  goDeps = ./deps.nix;
+  goPackagePath = "github.com/kamilchm/nixops-dns";
+
+  src = fetchFromGitHub {
+    owner = "kamilchm";
+    repo = "nixops-dns";
+    rev = "v${version}";
+    sha256 = "1fyqwk2knrv40zpf71a56bjyaycr3p6fzrqq7gaan056ydy83cai";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/kamilchm/nixops-dns/";
+    description = "DNS server for resolving NixOps machines";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kamilchm sorki ];
+  };
+}
diff --git a/pkgs/tools/package-management/nixops/deps.nix b/pkgs/tools/package-management/nixops/deps.nix
deleted file mode 100644
index 7da38f83e7fe..000000000000
--- a/pkgs/tools/package-management/nixops/deps.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-[
-  {
-    goPackagePath = "github.com/mattn/go-sqlite3";
-    fetch = {
-      type = "git";
-      url = "https://github.com/mattn/go-sqlite3";
-      rev = "b4142c444a8941d0d92b0b7103a24df9cd815e42";
-      sha256 = "0xq2y4am8dz9w9aaq24s1npg1sn8pf2gn4nki73ylz2fpjwq9vla";
-    };
-  }
-  {
-    goPackagePath = "github.com/miekg/dns";
-    fetch = {
-      type = "git";
-      url = "https://github.com/miekg/dns";
-      rev = "75229eecb7af00b2736e93b779a78429dcb19472";
-      sha256 = "1vsjy07kkyx11iz4qsihhykac3ddq3ywdgv6bwrv407504f7x6wl";
-    };
-  }
-]
diff --git a/pkgs/tools/package-management/nixops/nixops-dns.nix b/pkgs/tools/package-management/nixops/nixops-dns.nix
deleted file mode 100644
index cf633a65ca53..000000000000
--- a/pkgs/tools/package-management/nixops/nixops-dns.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildGoPackage
-, fetchFromGitHub }:
-
-buildGoPackage rec {
-  pname = "nixops-dns";
-  version = "1.0";
-
-  goDeps = ./deps.nix;
-  goPackagePath = "github.com/kamilchm/nixops-dns";
-
-  src = fetchFromGitHub {
-    owner = "kamilchm";
-    repo = "nixops-dns";
-    rev = "v${version}";
-    sha256 = "1fyqwk2knrv40zpf71a56bjyaycr3p6fzrqq7gaan056ydy83cai";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/kamilchm/nixops-dns/";
-    description = "DNS server for resolving NixOps machines";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kamilchm sorki ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8244c58a0902..9c93b7d040d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40565,8 +40565,6 @@ with pkgs;
 
   nixops_unstable = lowPrio (callPackage ../applications/networking/cluster/nixops { });
 
-  nixops-dns = callPackage ../tools/package-management/nixops/nixops-dns.nix { };
-
   /*
     Evaluate a NixOS configuration using this evaluation of Nixpkgs.
 
