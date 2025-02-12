From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] darwin.libpcap: 135 -> 137
Date: Wed, 12 Feb 2025 03:30:59 +0000
Message-ID: <381343.patch.dab00cce78f9@nixpkgs.nixlore.dev>
In-Reply-To: <381343@nixpkgs.nixlore.dev>
References: <381343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381343/commits/dab00cce78f9f4d5a8d5b497b301d5169f455a72
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was unhappy about missing BPF `struct` stuff. I’m not sure why
the private header thing was like that previously but it builds fine
like this.
---
 .../apple-source-releases/libpcap/package.nix | 21 +------------------
 .../apple-source-releases/versions.json       |  4 ++--
 2 files changed, 3 insertions(+), 22 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
index 4ad2619face8..aba3fc53a4f7 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
@@ -26,26 +26,7 @@ let
       unifdef -x 1 -DPRIVATE -o "$out/include/net/droptap.h" '${xnu}/bsd/net/droptap.h'
       unifdef -x 1 -DPRIVATE -o "$out/include/net/iptap.h" '${xnu}/bsd/net/iptap.h'
       unifdef -x 1 -DPRIVATE -o "$out/include/net/pktap.h" '${xnu}/bsd/net/pktap.h'
-
-      cat <<EOF > "$out/include/net/bpf.h"
-      #pragma once
-      #include_next <net/bpf.h>
-      $(sed -n \
-        -e '/^struct bpf_comp_stats\s*{/,/};/p' \
-        -e '/^struct bpf_hdr_ext\s*{/,/};/p' \
-        -e '/^#define BIOCGBATCHWRITE\s/p' \
-        -e '/^#define BIOCGHDRCOMPSTATS\s/p' \
-        -e '/^#define BIOCGIFATTACHCOUNT\s/p' \
-        -e '/^#define BIOCGWRITEMAX\s/p' \
-        -e '/^#define BIOCSBATCHWRITE\s/p' \
-        -e '/^#define BIOCSEXTHDR\s/p' \
-        -e '/^#define BIOCSHEADDROP\s/p' \
-        -e '/^#define BIOCSPKTHDRV2\s/p' \
-        -e '/^#define BIOCSTRUNCATE\s/p' \
-        -e '/^#define BIOCSWANTPKTAP\s/p' \
-        -e '/^#define BIOCSWRITEMAX\s/p' \
-        '${xnu}/bsd/net/bpf.h')
-      EOF
+      unifdef -x 1 -DPRIVATE -o "$out/include/net/bpf.h" '${xnu}/bsd/net/bpf.h'
 
       cat <<EOF > "$out/include/net/if.h"
       #pragma once
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index fed5025dc248..907c5797a929 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -60,8 +60,8 @@
     "version": "109"
   },
   "libpcap": {
-    "hash": "sha256-x5mKK6LXGS3LBRUVNZwxA750a0NoRScTpoDUsumlg+s=",
-    "version": "135"
+    "hash": "sha256-RViIXv5zP2Bcive5qrcfb9vNWwhSe6fGCaToSgDYNxU=",
+    "version": "137"
   },
   "libresolv": {
     "hash": "sha256-ndGcicbHizPazTCB0P3aioDOv7IJPmTOgLnioFHH2+o=",
