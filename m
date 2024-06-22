From: "Jonas Juselius" <jonas.juselius@oceanbox.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certmgr: fix kubernetes system certs recreate loop
Date: Sat, 22 Jun 2024 06:24:23 +0000
Message-ID: <321678.patch.c8b1b997baee@nixpkgs.nixlore.dev>
In-Reply-To: <321678@nixpkgs.nixlore.dev>
References: <321678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321678/commits/c8b1b997baeeaaf6ec5ab41b0f2bca641f87a84a
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certmgr/package.nix                |  2 ++
 pkgs/by-name/ce/certmgr/system-service-certs.patch | 14 ++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ce/certmgr/system-service-certs.patch

diff --git a/pkgs/by-name/ce/certmgr/package.nix b/pkgs/by-name/ce/certmgr/package.nix
index e5579125a2ca..f966811f24c5 100644
--- a/pkgs/by-name/ce/certmgr/package.nix
+++ b/pkgs/by-name/ce/certmgr/package.nix
@@ -16,6 +16,8 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  patches = [ ./system-service-certs.patch ];
+
   ldflags = [ "-s" "-w" ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/ce/certmgr/system-service-certs.patch b/pkgs/by-name/ce/certmgr/system-service-certs.patch
new file mode 100644
index 000000000000..0201d0d131fa
--- /dev/null
+++ b/pkgs/by-name/ce/certmgr/system-service-certs.patch
@@ -0,0 +1,14 @@
+diff --git a/cert/verification.go b/cert/verification.go
+index 39f255c..97fa613 100644
+--- a/cert/verification.go
++++ b/cert/verification.go
+@@ -10,6 +10,9 @@ import (
+
+ // CertificateMatchesHostname checks if the Certificates hosts are the same as the given hosts
+ func CertificateMatchesHostname(hosts []string, cert *x509.Certificate) bool {
++	// kubernetes system certs (i.e. CN=system:kube-proxy)
++	if len(hosts) == 1 && len(cert.DNSNames)+len(cert.IPAddresses) == 0 { return true }
++
+ 	a := make([]string, len(hosts))
+ 	for idx := range hosts {
+ 		// normalize the IPs.
