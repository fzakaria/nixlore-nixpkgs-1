From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Mon, 18 Dec 2023 08:55:39 +0000
Message-ID: <269042.c1859833572@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-1859833572
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build this on top of your other PR for `swift-tools-support-core` I got a hash mismatch for the generated dependencies. Here's the diff I got after fixing those:

Diff from your generated files to the ones I got today (click to expand)
```patch
diff --git a/pkgs/by-name/sw/swift-mesonlsp/generated/default.nix b/pkgs/by-name/sw/swift-mesonlsp/generated/default.nix
index f6111300ff76..031954131be3 100644
--- a/pkgs/by-name/sw/swift-mesonlsp/generated/default.nix
+++ b/pkgs/by-name/sw/swift-mesonlsp/generated/default.nix
@@ -3,8 +3,8 @@
   workspaceStateFile = ./workspace-state.json;
   hashes = {
     "BitByteData" = "1bvbf89q6ivvy5q87k3jc07d5if5gvimz0shir8d6jw1pv5mn4ws";
-    "console-kit" = "0j249lzx9sywj80a9glwv480lzybf9a4cznhdfw5qrk7n7ckf13y";
-    "indexstore-db" = "02al5rk807685ian3xckpdl00yplm8v92b7gq1prw7abll8k6hnq";
+    "console-kit" = "1pn61rigw0svwig6d194sd0gqzfdxvra8vdkdyi5pqawra3xqgyd";
+    "indexstore-db" = "0plwcrh8z321x0i4psqg5lja2bm0lyc79winbx3v2jhdq5l1v9rg";
     "Perfect-INIParser" = "1v7q0bj4x87npanczn7yiicbg3c78wxjyww6cfkd1ipnvjh1gjmx";
     "sourcekit-lsp" = "1ybi92zspb20zx969xhcf9hzrjv5p01fjq9jibpk41pqqjch1whi";
     "SWCompression" = "1arjrx1w78v9p8ma8gp8fj79bggnp014433r46gxq8jja3qilwic";
@@ -15,12 +15,12 @@
     "swift-certificates" = "1kfgmwg9pdihnxq9b5r22b9w2fxcmciac24rl0az1v0zkzj495wz";
     "swift-collections" = "11d2vs2xxxbkvqqhm941y3an58qh52gfi6pv6xlar9873igijryq";
     "swift-crypto" = "1vng5mpbjx73w8z9a5j3mbpyq6mnqzc8rsqk9b3mckzznvvpih4m";
-    "swift-driver" = "108a1qr4syzngscb9lxil0r53l4ldjk56h0mr2jys52nlj543ad8";
-    "swift-llbuild" = "0q0ia2sfcdpkm29www34sdjgw9820xjbyc2gsi1gv6di0b5ar2aw";
+    "swift-driver" = "1cxl25kiz90kn4wldq64v9p1dyvggyfibf7f96anf130j9kg9rvx";
+    "swift-llbuild" = "19la95ld4vs3xlfvf560q1kq039f5dyj3rsmh0wzfaivxl9p5w83";
     "swift-log" = "17yshnwxr69d852a852l7dfhbja8gg7xah1pj7m5snah1q3k9vy7";
     "swift-nio" = "1gdhprgcp8kh9pg00j6rg7v3wcc7xkv5bgx2sfcdgcic1jh9lm0n";
-    "swift-package-manager" = "1wnyadisrwyjbb0xi3axpwrlxc9zjy0ckzg9j025c24saf1p952w";
-    "swift-syntax" = "1mz92x9hjs14wfp4qhj8dy35b7jkksj9lig6sm2rp2dqi6psbnxd";
+    "swift-package-manager" = "183pdf6m6rmh7ww854bzwvz47wkj9z4w4a3k697jasc8dka7lbmi";
+    "swift-syntax" = "18lvnz4j44f01srk129k2p4gjb143992ysqc2q3cwyfwsfk2gqcd";
     "swift-system" = "0402hkx2q2dv27gccnn8ma79ngvwiwzkhcv4zlcdldmy6cgi0px7";
     "swift-tools-support-core" = "0lmib1d16q0yidxaxl5szfcqwni9i1916pcqgy572h4i06qn20m2";
     "SwiftTreeSitter" = "13a8x2mms4dhv9rl94zv1jkmjbs718fawxnb0cw23qwnba17xv26";
diff --git a/pkgs/by-name/sw/swift-mesonlsp/generated/workspace-state.json b/pkgs/by-name/sw/swift-mesonlsp/generated/workspace-state.json
index d5658a76a613..91e112effb90 100644
--- a/pkgs/by-name/sw/swift-mesonlsp/generated/workspace-state.json
+++ b/pkgs/by-name/sw/swift-mesonlsp/generated/workspace-state.json
@@ -29,8 +29,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "2e3e205e8d7563d5c1a6f1c8992616d337f632e6",
-            "version": "4.11.0"
+            "revision": "a7dd7001196d39b758e4990ec0f26f80162f4c84",
+            "version": "4.14.0"
           },
           "name": "sourceControlCheckout"
         },
@@ -47,7 +47,7 @@
         "state": {
           "checkoutState": {
             "branch": "main",
-            "revision": "89ec16c2ac1bb271614e734a2ee792224809eb20"
+            "revision": "5eac09c9a7b92303780e1ce7ea4aa5ee70226d56"
           },
           "name": "sourceControlCheckout"
         },
@@ -233,7 +233,7 @@
         "state": {
           "checkoutState": {
             "branch": "main",
-            "revision": "e0604b6195ccd53072c9455ee8f99b6bb094e911"
+            "revision": "d5c60fe47675e787f7589b04426e8aad127c90a8"
           },
           "name": "sourceControlCheckout"
         },
@@ -250,7 +250,7 @@
         "state": {
           "checkoutState": {
             "branch": "main",
-            "revision": "8333c9db6a0fde517c5527540b859d3ec41c5e08"
+            "revision": "bc3ffd54c2bfa8ce2214d1342860f07ae44922d1"
           },
           "name": "sourceControlCheckout"
         },
@@ -301,7 +301,7 @@
         "state": {
           "checkoutState": {
             "branch": "main",
-            "revision": "8e318dc5e3e7beafcd1f224daea10ffdc0ce8707"
+            "revision": "b368b96f9c3b5d360cd9e058fa106eff029c5fb3"
           },
           "name": "sourceControlCheckout"
         },
@@ -318,7 +318,7 @@
         "state": {
           "checkoutState": {
             "branch": "main",
-            "revision": "7c1c56c0aa505c939b210b9f3b6797417107820a"
+            "revision": "184930ad29dbfa924e9568f49daee8ad0f376223"
           },
           "name": "sourceControlCheckout"
         },
```
Not quite sure what would cause these changes since everything else seems to have stayed the same, especially the `Swift-MesonLSP` version.
