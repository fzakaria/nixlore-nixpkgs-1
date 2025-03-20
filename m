From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbigkit: fix darwin build, mark unbroken
Date: Thu, 20 Mar 2025 18:22:29 +0000
Message-ID: <391627.patch.ea20ae92fe24@nixpkgs.nixlore.dev>
In-Reply-To: <391627@nixpkgs.nixlore.dev>
References: <391627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391627/commits/ea20ae92fe24cec54458a9a581db92deccbc558d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In ab24b9495e8cf0fb6c079beea95d82eaba63e7e9, shared object building was
adjusted to use `-soname`, which does not work on Darwin, so condition
out those patches and the `install`.
---
 pkgs/by-name/jb/jbigkit/package.nix | 101 +++++++++++++++-------------
 1 file changed, 55 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
index 92fc9d96d1ea..2644101e8eb5 100644
--- a/pkgs/by-name/jb/jbigkit/package.nix
+++ b/pkgs/by-name/jb/jbigkit/package.nix
@@ -14,37 +14,40 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3nEGtr+vSV1oZcfdesbKE4G9EuDYFAXqgefyFnJj2TI=";
   };
 
-  patches = [
-    # Archlinux patch: build shared object
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-shared_lib.patch";
-      hash = "sha256-+efeeKg3FJ/TjSOj58kD+DwnaCm3zhGzKLfUes/d5rg=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-ldflags.patch";
-      hash = "sha256-ik3NifyuhDHnIMTrNLAKInPgu2F5u6Gvk9daqrn8ZhY=";
-    })
-    # Archlinux patch: update coverity
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-coverity.patch";
-      hash = "sha256-APm9A2f4sMufuY3cnL9HOcSCa9ov3pyzgQTTKLd49/E=";
-    })
-    # Archlinux patch: fix build warnings
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-build_warnings.patch";
-      hash = "sha256-lDEJ1bvZ+zR7K4CiTq+aXJ8PGjILE3W13kznLLlGOOg=";
-    })
-    # Archlinux patch: this helps users to reduce denial-of-service risks, as in CVE-2017-9937
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0013-new-jbig.c-limit-s-maxmem-maximum-decoded-image-size.patch";
-      hash = "sha256-Yq5qCTF7KZTrm4oeWbpctb+QLt3shJUGEReZvd0ey9k=";
-    })
-    # Archlinux patch: fix heap overflow
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0015-jbg_newlen-check-for-end-of-file-within-MARKER_NEWLE.patch";
-      hash = "sha256-F3qA/btR9D9NfzrNY76X4Z6vG6NrisI36SjCDjS+F5s=";
-    })
-  ];
+  patches =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      # Archlinux patch: build shared object
+      (fetchpatch {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-shared_lib.patch";
+        hash = "sha256-+efeeKg3FJ/TjSOj58kD+DwnaCm3zhGzKLfUes/d5rg=";
+      })
+      (fetchpatch {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-ldflags.patch";
+        hash = "sha256-ik3NifyuhDHnIMTrNLAKInPgu2F5u6Gvk9daqrn8ZhY=";
+      })
+    ]
+    ++ [
+      # Archlinux patch: update coverity
+      (fetchpatch {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-coverity.patch";
+        hash = "sha256-APm9A2f4sMufuY3cnL9HOcSCa9ov3pyzgQTTKLd49/E=";
+      })
+      # Archlinux patch: fix build warnings
+      (fetchpatch {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-build_warnings.patch";
+        hash = "sha256-lDEJ1bvZ+zR7K4CiTq+aXJ8PGjILE3W13kznLLlGOOg=";
+      })
+      # Archlinux patch: this helps users to reduce denial-of-service risks, as in CVE-2017-9937
+      (fetchpatch {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0013-new-jbig.c-limit-s-maxmem-maximum-decoded-image-size.patch";
+        hash = "sha256-Yq5qCTF7KZTrm4oeWbpctb+QLt3shJUGEReZvd0ey9k=";
+      })
+      # Archlinux patch: fix heap overflow
+      (fetchpatch {
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0015-jbg_newlen-check-for-end-of-file-within-MARKER_NEWLE.patch";
+        hash = "sha256-F3qA/btR9D9NfzrNY76X4Z6vG6NrisI36SjCDjS+F5s=";
+      })
+    ];
 
   makeFlags = [
     "AR=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar"
@@ -61,26 +64,32 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -vDm 644 libjbig/*.h -t "$out/include/"
-    install -vDm 755 pbmtools/{jbgtopbm{,85},pbmtojbg{,85}} -t "$out/bin/"
-    install -vDm 644 pbmtools/*.1* -t "$out/share/man/man1/"
+  installPhase =
+    ''
+      runHook preInstall
 
-    install -vDm 755 libjbig/*.so.* -t "$out/lib/"
-    for lib in libjbig.so libjbig85.so; do
-      ln -sv "$lib.${finalAttrs.version}" "$out/lib/$lib"
-      ln -sv "$out/lib/$lib.${finalAttrs.version}" "$out/lib/$lib.0"
-    done
-
-    runHook postInstall
-  '';
+      mkdir -p $out/{bin,include,lib,share/man/man1}
+      install -vDm 644 libjbig/*.h -t "$out/include/"
+      install -vDm 755 pbmtools/{jbgtopbm{,85},pbmtojbg{,85}} -t "$out/bin/"
+      install -vDm 644 pbmtools/*.1* -t "$out/share/man/man1/"
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      install -vDm 755 libjbig/*.so.* -t "$out/lib/"
+      for lib in libjbig.so libjbig85.so; do
+        ln -sv "$lib.${finalAttrs.version}" "$out/lib/$lib"
+        ln -sv "$out/lib/$lib.${finalAttrs.version}" "$out/lib/$lib.0"
+      done
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+      install -vDm 644 libjbig/libjbig*.a $out/lib
+    ''
+    + ''
+      runHook postInstall
+    '';
 
   doCheck = true;
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Software implementation of the JBIG1 data compression standard";
     homepage = "http://www.cl.cam.ac.uk/~mgk25/jbigkit/";
     license = lib.licenses.gpl2Plus;
