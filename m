From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Wed, 07 May 2025 07:46:42 +0000
Message-ID: <403479.c2857464865@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#issuecomment-2857464865
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sidenote: the correct fix to https://github.com/NixOS/nixpkgs/pull/403483 would have been to just add `libGL` to the `openGLSupport` section:

```diff
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 841415a4b6e2..5d9e7dafbb50 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -29,6 +29,7 @@
   attr,
   libcap,
   libcap_ng,
+  libGL,
   socat,
   libslirp,
   apple-sdk_13,
@@ -239,6 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals openGLSupport [
       libgbm
       libepoxy
+      libGL
       libdrm
     ]
     ++ lib.optionals rutabagaSupport [ rutabaga_gfx ]
```
But eh, propagation would catch that.
