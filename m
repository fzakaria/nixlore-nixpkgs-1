From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] setup-hooks/separate-debug-info.sh: provide `dontCompressDebugSections` knob
Date: Sat, 09 Dec 2023 09:21:52 +0000
Message-ID: <273096.patch.6c3bcd1d40b7@nixpkgs.nixlore.dev>
In-Reply-To: <273096@nixpkgs.nixlore.dev>
References: <273096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273096/commits/6c3bcd1d40b7dbcaabb5057fdebe73f023d6a280
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `bpftool` is not able to handle compressed debugging sections
when building 32-bit systemd:
    https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1846205807

Let's provide a knob to flip debugging sections compression off.
---
 pkgs/build-support/setup-hooks/separate-debug-info.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index 197e8a920b70..ffd990a4ad46 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -1,6 +1,13 @@
 export NIX_SET_BUILD_ID=1
-export NIX_LDFLAGS+=" --compress-debug-sections=zlib"
-export NIX_CFLAGS_COMPILE+=" -ggdb -Wa,--compress-debug-sections"
+export NIX_CFLAGS_COMPILE+=" -ggdb"
+if [[ -z "${dontCompressDebugSections-}" ]]; then
+    # Sometimes tools try to process debugging sections and fail on
+    # unusual compression mode like `bpftool`:
+    #   https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1846205807
+    # Provide a knob to disable compression.
+    export NIX_CFLAGS_COMPILE+=" -Wa,--compress-debug-sections"
+    export NIX_LDFLAGS+=" --compress-debug-sections=zlib"
+fi
 export NIX_RUSTFLAGS+=" -g"
 
 fixupOutputHooks+=(_separateDebugInfo)
