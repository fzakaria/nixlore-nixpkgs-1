From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Tue, 29 Oct 2024 07:10:07 +0000
Message-ID: <351868.c2443388180@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2443388180
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 25075f612df8..004d0bbca94b 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -4,7 +4,7 @@
 , fetchurl
 , fetchFromGitHub
 , fetchPypi
-, fetchpatch
+, fetchpatch2
 
 # Build time
 , autoconf
@@ -314,6 +314,16 @@ in rec {
     pname = "ceph";
     inherit src version;
 
+    patches = [
+      (fetchpatch2 {
+        name = "ceph-s3select-arrow-18-compat.patch";
+        url = "https://github.com/ceph/s3select/commit/f333ec82e6e8a3f7eb9ba1041d1442b2c7cd0f05.patch";
+        hash = "sha256-21fi5tMIs/JmuhwPYMWtampv/aqAe+EoPAXZLJlOvgo=";
+        stripLen = 1;
+        extraPrefix = "src/s3select/";
+      })
+    ];
+
     nativeBuildInputs = [
       autoconf # `autoreconf` is called, e.g. for `qatlib_ext`
       automake # `aclocal` is called, e.g. for `qatlib_ext`
```
Fixes ceph (cc @nh2).
