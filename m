From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.mkEUI64Suffix: bring @hsjobeki suggestions
Date: Thu, 12 Jun 2025 09:00:30 +0000
Message-ID: <416086.patch.68253aae9bd7@nixpkgs.nixlore.dev>
In-Reply-To: <416086@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086/commits/68253aae9bd742cff45706ab66e470ab7502b728
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renamed `mac` to `octets` in hextets combining step for better var
naming; rephrased error message to provide a hint of expected format;
replaced `Arguments` with `Inputs` in docstring; added more test cases
for invalid hex digits; added comments in hextets combining step;
---
 lib/network/default.nix | 25 ++++++++++++++++-------
 lib/tests/network.sh    | 44 +++++++++++++++++++++++------------------
 2 files changed, 43 insertions(+), 26 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 14d801244966..54934b138db0 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -70,7 +70,7 @@ in
       mkEUI64Suffix :: String -> String
       ```
 
-      # Argumemts
+      # Inputs
 
       mac
       : The MAC address (may contain these delimiters: `:`, `-` or `.` but it's not necessary)
@@ -82,14 +82,25 @@ in
         (match "^([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})$")
 
         # check if there are matches
-        (matches: if matches == null then throw ''"${mac}" doesn't meet MAC address criteria'' else matches)
+        (
+          matches:
+          if matches == null then
+            throw ''"${mac}" is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)''
+          else
+            matches
+        )
 
         # transform to result hextets
-        (mac: [
-          (toHexString (bitXor 512 (fromHexString ((elemAt mac 0) + (elemAt mac 1)))))
-          "${elemAt mac 2}ff"
-          "fe${elemAt mac 3}"
-          ((elemAt mac 4) + (elemAt mac 5))
+        (octets: [
+          # combine 1st and 2nd octets into first hextet, flip U/L bit, 512 = 0x200
+          (toHexString (bitXor 512 (fromHexString ((elemAt octets 0) + (elemAt octets 1)))))
+
+          # combine 3rd and 4th octets, combine them, insert fffe pattern in between to get next two hextets
+          "${elemAt octets 2}ff"
+          "fe${elemAt octets 3}"
+
+          # combine 5th and 6th octets into the last hextet
+          ((elemAt octets 4) + (elemAt octets 5))
         ])
 
         # concat to result suffix
diff --git a/lib/tests/network.sh b/lib/tests/network.sh
index b0c917b8b222..e873ac851fe8 100755
--- a/lib/tests/network.sh
+++ b/lib/tests/network.sh
@@ -132,24 +132,30 @@ expectSuccess 'mkEUI64Suffix "ffffffffffff"'       '"fdff:ffff:feff:ffff"'
 expectSuccess 'mkEUI64Suffix "00.00.00.00.00.00"'  '"200:00ff:fe00:0000"'
 expectSuccess 'mkEUI64Suffix "000000000000"'       '"200:00ff:fe00:0000"'
 
-expectFailure 'mkEUI64Suffix "123456789AB"'        "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "123456789A"'         "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "123456789"'          "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "12345678"'           "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "1234567"'            "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "123456"'             "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "12345"'              "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "1234"'               "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "123"'                "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "12"'                 "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "1"'                  "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix ""'                   "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "------------"'       "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "............"'       "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "::::::::::::"'       "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "1:2:3:4:5:6"'        "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "0.0.0.0.0.0"'        "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "00:11:-2:AA:BB:CC"'  "doesn't meet MAC address criteria"
-expectFailure 'mkEUI64Suffix "00:-11:22:AA:BB:CC"' "doesn't meet MAC address criteria"
+expectFailure 'mkEUI64Suffix "123456789AB"'        "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "123456789A"'         "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "123456789"'          "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "12345678"'           "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "1234567"'            "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "123456"'             "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "12345"'              "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "1234"'               "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "123"'                "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "12"'                 "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "1"'                  "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix ""'                   "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "------------"'       "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "............"'       "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "::::::::::::"'       "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "1:2:3:4:5:6"'        "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "0.0.0.0.0.0"'        "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "00:11:-2:AA:BB:CC"'  "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "00:-11:22:AA:BB:CC"' "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "ab:cd:ef:g0:12:34'   "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "AB:CD:EF:G0:12:34'   "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "ab:cd:ef:gh:jk:lm'   "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "AB:CD:EF:GH:JK:LM'   "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "01:23:3a:bc:de:fg"'  "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
+expectFailure 'mkEUI64Suffix "01:23:3A:BC:DE:FG"'  "is not a valid MAC address (expected 6 octets of hex digits with optional delimiters)"
 
 echo >&2 tests ok
