From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesos-dns: move to by-name
Date: Fri, 16 Aug 2024 02:36:22 +0000
Message-ID: <335002.patch.79dd2d35fcda@nixpkgs.nixlore.dev>
In-Reply-To: <335002@nixpkgs.nixlore.dev>
References: <335002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335002/commits/79dd2d35fcda86733d8a9a7a42edf620d34859cb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesos-dns/package.nix | 28 +++++++++++++++++++++++++++
 pkgs/servers/mesos-dns/default.nix    | 28 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/me/mesos-dns/package.nix
 delete mode 100644 pkgs/servers/mesos-dns/default.nix

diff --git a/pkgs/by-name/me/mesos-dns/package.nix b/pkgs/by-name/me/mesos-dns/package.nix
new file mode 100644
index 000000000000..1760a41777df
--- /dev/null
+++ b/pkgs/by-name/me/mesos-dns/package.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "mesos-dns";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "m3scluster";
+    repo = "mesos-dns";
+    rev = "v${version}";
+    hash = "sha256-lURD0WAHC4klRdV6/YhKNtXh03zcVuDzTj/LvKYomLk=";
+  };
+
+  vendorHash = "sha256-OILARWv9CDQEzzn7He/P8Z2Ug7m05AqOndoeM1sUpII=";
+
+  subPackages = [ "." ];
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    homepage = "https://m3scluster.github.io/mesos-dns/";
+    changelog = "https://github.com/m3scluster/mesos-dns/releases/tag/v${version}";
+    description = "DNS-based service discovery for Mesos";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "mesos-dns";
+  };
+}
diff --git a/pkgs/servers/mesos-dns/default.nix b/pkgs/servers/mesos-dns/default.nix
deleted file mode 100644
index 1760a41777df..000000000000
--- a/pkgs/servers/mesos-dns/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "mesos-dns";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "m3scluster";
-    repo = "mesos-dns";
-    rev = "v${version}";
-    hash = "sha256-lURD0WAHC4klRdV6/YhKNtXh03zcVuDzTj/LvKYomLk=";
-  };
-
-  vendorHash = "sha256-OILARWv9CDQEzzn7He/P8Z2Ug7m05AqOndoeM1sUpII=";
-
-  subPackages = [ "." ];
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    homepage = "https://m3scluster.github.io/mesos-dns/";
-    changelog = "https://github.com/m3scluster/mesos-dns/releases/tag/v${version}";
-    description = "DNS-based service discovery for Mesos";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "mesos-dns";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c2d43976886..0acf353a4997 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16774,8 +16774,6 @@ with pkgs;
 
   me_cleaner = callPackage ../tools/misc/me_cleaner { };
 
-  mesos-dns = callPackage ../servers/mesos-dns { };
-
   metamath = callPackage ../development/interpreters/metamath { };
 
   minder = callPackage ../applications/misc/minder { };
