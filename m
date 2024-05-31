From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxQuic: apply patches for CVE-2024-32760, CVE-2024-31079, CVE-2024-35200 and CVE-2024-34161
Date: Fri, 31 May 2024 10:26:56 +0000
Message-ID: <316119.patch.0a4cb92cfbef@nixpkgs.nixlore.dev>
In-Reply-To: <316119@nixpkgs.nixlore.dev>
References: <316119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316119/commits/0a4cb92cfbef90077b7ae5eb79fd832d675ec7b3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/quic.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/servers/http/nginx/quic.nix b/pkgs/servers/http/nginx/quic.nix
index ea5af571f110..3eeabd2e3d86 100644
--- a/pkgs/servers/http/nginx/quic.nix
+++ b/pkgs/servers/http/nginx/quic.nix
@@ -1,5 +1,6 @@
 { callPackage
 , nginxMainline
+, fetchpatch
 , ...
 } @ args:
 
@@ -11,4 +12,37 @@ callPackage ./generic.nix args {
   configureFlags = [
     "--with-http_v3_module"
   ];
+
+  extraPatches = [
+    (fetchpatch {
+      name = "CVE-2024-32760_CVE-2024-31079_CVE-2024-35200_CVE-2024-34161_1.patch";
+      url = "https://hg.nginx.org/nginx/raw-rev/04bc350b2919";
+      hash = "sha256-zIt5epu1vox8z9oONuHF+eYLrECxVZPMOjI2rp6yBTQ=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32760_CVE-2024-31079_CVE-2024-35200_CVE-2024-34161_2.patch";
+      url = "https://hg.nginx.org/nginx/raw-rev/08f8e9c33a08";
+      hash = "sha256-w324E98LgRDaMF9RKQdUCmntMv2vxdBTPDLk+Y2Gb9Y=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32760_CVE-2024-31079_CVE-2024-35200_CVE-2024-34161_3.patch";
+      url = "https://hg.nginx.org/nginx/raw-rev/ed593e26c79a";
+      hash = "sha256-yrBKfsGlI93ln1jlvBCY5PspPED40mOH80xWH7WjXOE=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32760_CVE-2024-31079_CVE-2024-35200_CVE-2024-34161_4.patch";
+      url = "https://hg.nginx.org/nginx/raw-rev/e4e9d7003b31";
+      hash = "sha256-FVEWP4bUaWAx5aKoAvn2qFWZ6aWb9PhAJeUV25wXMrw=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32760_CVE-2024-31079_CVE-2024-35200_CVE-2024-34161_5.patch";
+      url = "https://hg.nginx.org/nginx/raw-rev/b32b516f36b1";
+      hash = "sha256-rZj0f7YXlO2hLJ/NSANHmxoawlfyFJ9z3vfu35kt7XQ=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32760_CVE-2024-31079_CVE-2024-35200_CVE-2024-34161_6.patch";
+      url = "https://hg.nginx.org/nginx/raw-rev/5b3f409d55f0";
+      hash = "sha256-bURuSZyajMst2k/qIvE9XUVhEhOZ7vwlmL2zpCWyc48=";
+    })
+  ];
 }
