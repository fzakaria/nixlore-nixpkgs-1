From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsperf: add musl fix (#370881)
Date: Sat, 04 Jan 2025 15:56:04 +0000
Message-ID: <370881.patch.df13bea6f478@nixpkgs.nixlore.dev>
In-Reply-To: <370881@nixpkgs.nixlore.dev>
References: <370881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370881/commits/df13bea6f478c1c8e4be79c46415522ac761691b
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsperf/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/dn/dnsperf/package.nix b/pkgs/by-name/dn/dnsperf/package.nix
index d93cc772420e..6c6abd4db0b7 100644
--- a/pkgs/by-name/dn/dnsperf/package.nix
+++ b/pkgs/by-name/dn/dnsperf/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   autoreconfHook,
   fetchFromGitHub,
+  fetchpatch,
   ldns,
   libck,
   nghttp2,
@@ -33,6 +34,16 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  patches = lib.optionals stdenv.hostPlatform.isMusl [
+    # dnsperf doesn't have support for musl (https://github.com/DNS-OARC/dnsperf/issues/265)
+    # and strerror_r returns int on non-glibc: https://github.com/NixOS/nixpkgs/issues/370498
+    # TODO: remove if better non-glibc detection is ever upstreamed
+    (fetchpatch {
+      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/5bd92b8f86a0bf15dddf8fa180adf14344d6cc15/testing/dnsperf/musl-perf_strerror_r.patch";
+      hash = "sha256-yTJHXkti/xSklmVfAV45lEsOiHy7oL1phImNTNtcPkM=";
+    })
+  ];
+
   doCheck = true;
 
   meta = with lib; {
