From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] certmgr: add patch to support URI SANs
Date: Wed, 05 Feb 2025 20:01:54 +0000
Message-ID: <379688.patch.16486cb78453@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688/commits/16486cb78453a0ff01a319b26f50ca5a839dd35a
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When creating certs for kubernetes, the CN and hosts can look like
`system:kube-apiserver`. When used for the certificate SAN, it's
categorized as a URI. Normal hostnames are categorized as DNS.

certmgr doesn't properly propagate URI SANs and ends up issuing them
with them not present. This still works since kubernetes usually only
checks the CN. However, certmgr checks that the certificate matches the
spec it was defined with. Since the spec has hosts but the SAN is not
present, it considers the certificate out-of-date and restarts the
relevant service.

In the case of kubernetes with `easyCerts`, this ends up restarting the
kubernetes apiserver every 30 minutes.
---
 pkgs/by-name/ce/certmgr/package.nix   |  4 +++
 pkgs/by-name/ce/certmgr/uri-san.patch | 52 +++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ce/certmgr/uri-san.patch

diff --git a/pkgs/by-name/ce/certmgr/package.nix b/pkgs/by-name/ce/certmgr/package.nix
index 0db056223236..b628968b45fb 100644
--- a/pkgs/by-name/ce/certmgr/package.nix
+++ b/pkgs/by-name/ce/certmgr/package.nix
@@ -16,6 +16,10 @@ buildGoModule rec {
     hash = "sha256-MgNPU06bv31tdfUnigcmct8UTVztNLXcmTg3H/J7mic=";
   };
 
+  patches = [
+    ./uri-san.patch
+  ];
+
   vendorHash = null;
 
   ldflags = [
diff --git a/pkgs/by-name/ce/certmgr/uri-san.patch b/pkgs/by-name/ce/certmgr/uri-san.patch
new file mode 100644
index 000000000000..59162b6ae55a
--- /dev/null
+++ b/pkgs/by-name/ce/certmgr/uri-san.patch
@@ -0,0 +1,52 @@
+commit 5c77efdad3f260eeb72431aab99470168249ec1b
+Author: Thomas Dy <thatsmydoing@gmail.com>
+Date:   Tue Feb 4 20:00:46 2025 +0900
+
+    Support certificates using URI SANs
+    
+    URI SANs were silently being stripped and that caused the certs to
+    always be out of sync.
+    
+    The cfssl code was fixed in https://github.com/cloudflare/cfssl/commit/763faa7f5632a49d4d40eb2c282c33ad352e23a6
+
+diff --git a/cert/verification.go b/cert/verification.go
+index 39f255c..baee7d9 100644
+--- a/cert/verification.go
++++ b/cert/verification.go
+@@ -20,11 +20,14 @@ func CertificateMatchesHostname(hosts []string, cert *x509.Certificate) bool {
+ 			a[idx] = ip.String()
+ 		}
+ 	}
+-	b := make([]string, len(cert.DNSNames), len(cert.DNSNames)+len(cert.IPAddresses))
++	b := make([]string, len(cert.DNSNames), len(cert.DNSNames)+len(cert.IPAddresses)+len(cert.URIs))
+ 	copy(b, cert.DNSNames)
+ 	for idx := range cert.IPAddresses {
+ 		b = append(b, cert.IPAddresses[idx].String())
+ 	}
++	for idx := range cert.URIs {
++		b = append(b, cert.URIs[idx].String())
++	}
+ 
+ 	if len(a) != len(b) {
+ 		return false
+diff --git a/vendor/github.com/cloudflare/cfssl/transport/ca/cfssl_provider.go b/vendor/github.com/cloudflare/cfssl/transport/ca/cfssl_provider.go
+index 8541855..421559d 100644
+--- a/vendor/github.com/cloudflare/cfssl/transport/ca/cfssl_provider.go
++++ b/vendor/github.com/cloudflare/cfssl/transport/ca/cfssl_provider.go
+@@ -206,12 +206,15 @@ func (cap *CFSSL) SignCSR(csrPEM []byte) (cert []byte, err error) {
+ 		return nil, err
+ 	}
+ 
+-	hosts := make([]string, len(csr.DNSNames), len(csr.DNSNames)+len(csr.IPAddresses))
++	hosts := make([]string, len(csr.DNSNames), len(csr.DNSNames)+len(csr.IPAddresses)+len(csr.URIs))
+ 	copy(hosts, csr.DNSNames)
+ 
+ 	for i := range csr.IPAddresses {
+ 		hosts = append(hosts, csr.IPAddresses[i].String())
+ 	}
++	for i := range csr.URIs {
++		hosts = append(hosts, csr.URIs[i].String())
++	}
+ 
+ 	sreq := &signer.SignRequest{
+ 		Hosts:   hosts,
