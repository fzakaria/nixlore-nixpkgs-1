From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: Add nixSupport.cc-cflags-link
Date: Sun, 10 Nov 2024 14:13:49 +0000
Message-ID: <355000.patch.645c4ca6540c@nixpkgs.nixlore.dev>
In-Reply-To: <355000@nixpkgs.nixlore.dev>
References: <355000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355000/commits/645c4ca6540c5071749cac78eed89c3ced229985
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this patch, I could not find a way to do `stdenv.cc.override {
nixSupport.* = ...; }` that would enable passing flags such as
`-fsanitize=address` to the linker driver.

There is `nixSupport.cc-ldflags`, but those flags go directly to the
linker via NIX_LDFLAGS which uses `-Wl,$flag`, and some flags need to be
sent to the driver via NIX_CFLAGS_LINK.

Another possibility I considered is to pass nixSupport.cc-cflags to the
link invocation, but I understand this is not considered ideal, leading
to unused flag warnings at best, and unintended behaviour at worst. It
is probably better to be able to explicitly pass flags to the linker
invocation.

Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/build-support/cc-wrapper/add-flags.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index cd5396f45f8b..5a90f79b5433 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -50,6 +50,10 @@ if [ -e @out@/nix-support/cc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
+if [ -e @out@/nix-support/cc-cflags-link ]; then
+    NIX_CFLAGS_LINK_@suffixSalt@="$(< @out@/nix-support/cc-cflags-link) $NIX_CFLAGS_LINK_@suffixSalt@"
+fi
+
 if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
