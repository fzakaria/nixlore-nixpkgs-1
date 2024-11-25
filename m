From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera-3500-4500: reorder source URLs
Date: Mon, 25 Nov 2024 12:36:20 +0000
Message-ID: <358959.c2497905764@nixpkgs.nixlore.dev>
In-Reply-To: <358959@nixpkgs.nixlore.dev>
References: <358959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358959#issuecomment-2497905764
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative approach, which I'm not recommending, is untested, and I mostly wrote as an exercise:

```diff
diff --git a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
index 690437256547..c21161fa9780 100644
--- a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
+++ b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
@@ -4,25 +4,52 @@
 , cups
 , autoPatchelfHook
 , python3Packages
+, writeShellScriptBin
+, curl
 
 # Sets the default paper format: use "EU" for A4, or "Global" for Letter
 , region ? "EU"
 }:
 
 assert region == "Global" || region == "EU";
 
 let
   kyodialog_version_short = "9";
   kyodialog_version_long = "9.0";
   date = "20221003";
+
+  curlWithHashCheck = checksum: pkgs.writeShellScriptBin "curl" ''
+    args=()
+    while (( $# > 0 )); do
+        if [[ "$1" = --output ]]; then
+            output_file="$2"
+        fi
+        args+=("$1")
+        shift
+    done
+
+    if [[ ! -v output_file ]]; then
+        echo 'No output file found in curl wrapper arguments' >&2
+        exit 1
+    fi
+
+    ${curl}/bin/curl "''${args[@]}" || exit "$?"
+
+    hash="$(sha256sum "$output_file")"
+    if [[ "$hash" != ${lib.escapeShellArg checksum}\ \ * ]]; then
+        echo "Unexpected checksum for downloaded file $hash" >&2
+        exit 1
+    fi
+  '';
+
+  fetchurl' = fetchurl.override {curl = curlWithHashCheck "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";};
 in
 stdenv.mkDerivation rec {
   pname = "cups-kyocera-3500-4500";
   version = "${kyodialog_version_long}-${date}";
 
   dontStrip = true;
 
-  src = fetchurl {
+  src = fetchurl' {
     # Steps to find the release download URL:
     # 1. Go to https://www.kyoceradocumentsolutions.us/en/support/downloads.html
     # 2. Search for printer model, e.g. "TASKalfa 6053ci"
```
