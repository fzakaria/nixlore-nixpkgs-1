From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gost: 2.11.5-unstable-2024-02-02 -> 2.12.0
Date: Sat, 22 Feb 2025 03:03:27 +0000
Message-ID: <384131.patch.1578c4c66038@nixpkgs.nixlore.dev>
In-Reply-To: <384131@nixpkgs.nixlore.dev>
References: <384131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384131/commits/1578c4c66038508a4b887c59eaaf24a3c25891ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gost/package.nix | 72 ++++++++++++++++----------------
 1 file changed, 37 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index 5a515427bd12..80a622fdea1f 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -1,66 +1,68 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGoModule,
-  fetchpatch,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "gost";
-  version = "2.11.5-unstable-2024-02-02";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "ginuerzh";
     repo = "gost";
-    rev = "fd57e80709aba9581757b1cd63b7d8f75e2385d2";
-    sha256 = "sha256-GkXsiUcH5hppgkkt4ddVMLm5riUDORVhjWBGHZXti5A=";
+    tag = "v${version}";
+    hash = "sha256-kNhWJiPF6DlxxVZvW7HJkvzSuGsrozZBhiVaw+a7mYs=";
   };
 
-  patches = [
-    # Bump quic-go to v0.41.0 for go 1.22 compatibility.
-    (fetchpatch {
-      url = "https://github.com/ginuerzh/gost/pull/1016/commits/c2e3f7e493bbb6ff1bc348f36e1a148d9d0c16ad.patch";
-      hash = "sha256-9OtuPIzzCymMAVbrDuhhPcxcac69gjAUm4ykXbH/pbo=";
-    })
-  ];
-
-  vendorHash = "sha256-mq95eHyW8XkqyLApSqVB3bv5VFSu6FuPap/mTQj8a9M=";
+  vendorHash = "sha256-7Wmd82sSMVAo1cGUi1EIig8h5drgy85D9FmSNtIBRqY=";
 
   postPatch = ''
     substituteInPlace http2_test.go \
-      --replace "TestH2CForwardTunnel" "SkipH2CForwardTunnel" \
-      --replace "TestH2ForwardTunnel" "SkipH2ForwardTunnel"
+      --replace-fail "TestH2CForwardTunnel" "SkipH2CForwardTunnel" \
+      --replace-fail "TestH2ForwardTunnel" "SkipH2ForwardTunnel"
 
     substituteInPlace resolver_test.go \
-      --replace '{NameServer{Addr: "1.1.1.1"}, "github", true},' "" \
-      --replace '{NameServer{Addr: "1.1.1.1"}, "github.com", true},' "" \
-      --replace '{NameServer{Addr: "1.1.1.1:53"}, "github.com", true},' "" \
-      --replace '{NameServer{Addr: "1.1.1.1:53", Protocol: "tcp"}, "github.com", true},' "" \
-      --replace '{NameServer{Addr: "1.1.1.1:853", Protocol: "tls"}, "github.com", true},' "" \
-      --replace '{NameServer{Addr: "1.1.1.1:853", Protocol: "tls", Hostname: "cloudflare-dns.com"}, "github.com", true},' "" \
-      --replace '{NameServer{Addr: "https://cloudflare-dns.com/dns-query", Protocol: "https"}, "github.com", true},' "" \
-      --replace '{NameServer{Addr: "https://1.0.0.1/dns-query", Protocol: "https"}, "github.com", true},' ""
+      --replace-fail '{NameServer{Addr: "1.1.1.1"}, "github", true},' "" \
+      --replace-fail '{NameServer{Addr: "1.1.1.1"}, "github.com", true},' "" \
+      --replace-fail '{NameServer{Addr: "1.1.1.1:53"}, "github.com", true},' "" \
+      --replace-fail '{NameServer{Addr: "1.1.1.1:53", Protocol: "tcp"}, "github.com", true},' "" \
+      --replace-fail '{NameServer{Addr: "1.1.1.1:853", Protocol: "tls"}, "github.com", true},' "" \
+      --replace-fail '{NameServer{Addr: "1.1.1.1:853", Protocol: "tls", Hostname: "cloudflare-dns.com"}, "github.com", true},' "" \
+      --replace-fail '{NameServer{Addr: "https://cloudflare-dns.com/dns-query", Protocol: "https"}, "github.com", true},' "" \
+      --replace-fail '{NameServer{Addr: "https://1.0.0.1/dns-query", Protocol: "https"}, "github.com", true},' ""
 
     # Skip TestShadowTCP, TestShadowUDP: #70 #71 #72 #78 #83 #85 #86 #87 #93
     substituteInPlace ss_test.go \
-      --replace '{url.User("xchacha20"), url.UserPassword("xchacha20", "123456"), false},' "" \
-      --replace '{url.UserPassword("xchacha20", "123456"), url.User("xchacha20"), false},' "" \
-      --replace '{url.UserPassword("xchacha20", "123456"), url.UserPassword("xchacha20", "abc"), false},' "" \
-      --replace '{url.UserPassword("CHACHA20-IETF-POLY1305", "123456"), url.UserPassword("CHACHA20-IETF-POLY1305", "123456"), true},' "" \
-      --replace '{url.UserPassword("AES-128-GCM", "123456"), url.UserPassword("AES-128-GCM", "123456"), true},' "" \
-      --replace '{url.User("AES-192-GCM"), url.UserPassword("AES-192-GCM", "123456"), false},' "" \
-      --replace '{url.UserPassword("AES-192-GCM", "123456"), url.User("AES-192-GCM"), false},' "" \
-      --replace '{url.UserPassword("AES-192-GCM", "123456"), url.UserPassword("AES-192-GCM", "abc"), false},' "" \
-      --replace '{url.UserPassword("AES-256-GCM", "123456"), url.UserPassword("AES-256-GCM", "123456"), true},' ""
+      --replace-fail '{url.User("xchacha20"), url.UserPassword("xchacha20", "123456"), false},' "" \
+      --replace-fail '{url.UserPassword("xchacha20", "123456"), url.User("xchacha20"), false},' "" \
+      --replace-fail '{url.UserPassword("xchacha20", "123456"), url.UserPassword("xchacha20", "abc"), false},' "" \
+      --replace-fail '{url.UserPassword("CHACHA20-IETF-POLY1305", "123456"), url.UserPassword("CHACHA20-IETF-POLY1305", "123456"), true},' "" \
+      --replace-fail '{url.UserPassword("AES-128-GCM", "123456"), url.UserPassword("AES-128-GCM", "123456"), true},' "" \
+      --replace-fail '{url.User("AES-192-GCM"), url.UserPassword("AES-192-GCM", "123456"), false},' "" \
+      --replace-fail '{url.UserPassword("AES-192-GCM", "123456"), url.User("AES-192-GCM"), false},' "" \
+      --replace-fail '{url.UserPassword("AES-192-GCM", "123456"), url.UserPassword("AES-192-GCM", "abc"), false},' "" \
+      --replace-fail '{url.UserPassword("AES-256-GCM", "123456"), url.UserPassword("AES-256-GCM", "123456"), true},' ""
   '';
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  # i/o timeout
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "-V";
+
+  meta = {
     description = "Simple tunnel written in golang";
     homepage = "https://github.com/ginuerzh/gost";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pmy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pmy ];
     mainProgram = "gost";
   };
 }
