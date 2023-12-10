From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] Add sysbox 0.6.2 package
Date: Sun, 10 Dec 2023 01:07:32 +0000
Message-ID: <273241.patch.633a0e50ba36@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/633a0e50ba3658fd79eb1989a0f9b4921d2401b6
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../virtualization/sysbox/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/virtualization/sysbox/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b22356e713c7..5c65f1a1c720 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8962,6 +8962,12 @@
     githubId = 15893072;
     name = "Josh van Leeuwen";
   };
+  juliosueiras = {
+    email = "juliosueiras@gmail.com";
+    github = "juliosueiras";
+    githubId = 3680302;
+    name = "Julio Tain Sueiras";
+  };
   jpagex = {
     name = "Jérémy Pagé";
     email = "contact@jeremypage.me";
diff --git a/pkgs/applications/virtualization/sysbox/default.nix b/pkgs/applications/virtualization/sysbox/default.nix
new file mode 100644
index 000000000000..c475aa31832f
--- /dev/null
+++ b/pkgs/applications/virtualization/sysbox/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sysbox";
+  version = "0.6.2";
+
+  src = fetchurl {
+    url = "https://downloads.nestybox.com/sysbox/releases/v0.6.2/sysbox-ce_${version}-0.linux_amd64.deb";
+    sha256 = "/Sh/LztaBytiw3j54e7uqizK0iu0jLOB0w2MhVxRtAE=";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+
+  unpackPhase = ''
+    dpkg-deb -R $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -rf usr/bin/* $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/nestybox/sysbox";
+    description = "An open-source, next-generation 'runc' that empowers rootless containers to run workloads such as Systemd, Docker, Kubernetes, just like VMs.";
+    license = licenses.apache;
+    maintainers = with maintainers; [ juliosueiras ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bce80d5ea35b..f5420b34c46a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -908,6 +908,8 @@ with pkgs;
 
   docker-slim = callPackage ../applications/virtualization/docker-slim { };
 
+  sysbox = callPackage ../applications/virtualization/sysbox { };
+
   doc2go = callPackage ../development/tools/doc2go { };
 
   docker-sync = callPackage ../tools/misc/docker-sync { };
