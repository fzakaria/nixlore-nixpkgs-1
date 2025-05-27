From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: strip weak C++ symbols in parallel
Date: Tue, 27 May 2025 05:34:31 +0000
Message-ID: <411299.patch.f398f4689046@nixpkgs.nixlore.dev>
In-Reply-To: <411299@nixpkgs.nixlore.dev>
References: <411299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411299/commits/f398f46890461191b939cdc194114404650df1fe
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stage of the bootstrapping was very slow and took several minutes
---
 pkgs/by-name/ap/apple-sdk/common/process-stubs.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
index 0f87f9c326bd..2e7cd382fa0c 100644
--- a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
@@ -44,15 +44,16 @@ self: super: {
       # it should hopefully be harmless.
       #
       # TODO FIXME: This is kind of horrible.
-      while read -r -d "" stub; do
-        printf 'Stripping weak C++ symbols from %s\n' "$stub"
+      find . -type f -name '*.tbd' -print0 | xargs -0 -P "$NIX_BUILD_CORES" -I {} sh -c '
+        stub="{}"
+        printf "Stripping weak C++ symbols from %s\n" "$stub"
         llvm-readtapi --filetype=tbd-v5 "$stub" \
-        | jq '
+        | jq "
           (.main_library, .libraries[]?).exported_symbols[]?.data.weak[]? |=
-            select(startswith("__Z") | not)
-        ' > $stub~
+          select(startswith(\"__Z\") | not)
+        " > $stub~
         llvm-readtapi --filetype=tbd-v4 $stub~ -o $stub
         rm $stub~
-      done < <(find . -name '*.tbd' -print0)
+      '
     '';
 }
