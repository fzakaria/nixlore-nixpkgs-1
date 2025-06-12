From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.mkEUI64Suffix: init
Date: Thu, 12 Jun 2025 09:00:28 +0000
Message-ID: <416086.patch.2a31d7e083a2@nixpkgs.nixlore.dev>
In-Reply-To: <416086@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086/commits/2a31d7e083a2887c37a9ac1ea471c36afab9f43d
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix         |  3 +++
 lib/network/default.nix | 52 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index d45e6de0c33f..f6984e3f53ee 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -567,6 +567,9 @@ let
       inherit (self.versions)
         splitVersion
         ;
+      inherit (self.network.ipv6)
+        mkEUI64Suffix
+        ;
     }
   );
 in
diff --git a/lib/network/default.nix b/lib/network/default.nix
index e0c583ee7506..14d801244966 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -1,6 +1,14 @@
 { lib }:
 let
   inherit (import ./internal.nix { inherit lib; }) _ipv6;
+  inherit (lib.strings) match concatStringsSep toLower;
+  inherit (lib.trivial)
+    pipe
+    bitXor
+    fromHexString
+    toHexString
+    ;
+  inherit (lib.lists) elemAt;
 in
 {
   ipv6 = {
@@ -45,5 +53,49 @@ in
       {
         inherit address prefixLength;
       };
+
+    /**
+      Converts a 48-bit MAC address into a EUI-64 IPv6 address suffix.
+
+      # Example
+
+      ```nix
+      mkEUI64Suffix "66:75:63:6B:20:75"
+      => "6475:63ff:fe6b:2075"
+      ```
+
+      # Type
+
+      ```
+      mkEUI64Suffix :: String -> String
+      ```
+
+      # Argumemts
+
+      mac
+      : The MAC address (may contain these delimiters: `:`, `-` or `.` but it's not necessary)
+    */
+    mkEUI64Suffix =
+      mac:
+      pipe mac [
+        # match mac address
+        (match "^([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})$")
+
+        # check if there are matches
+        (matches: if matches == null then throw ''"${mac}" doesn't meet MAC address criteria'' else matches)
+
+        # transform to result hextets
+        (mac: [
+          (toHexString (bitXor 512 (fromHexString ((elemAt mac 0) + (elemAt mac 1)))))
+          "${elemAt mac 2}ff"
+          "fe${elemAt mac 3}"
+          ((elemAt mac 4) + (elemAt mac 5))
+        ])
+
+        # concat to result suffix
+        (concatStringsSep ":")
+
+        toLower
+      ];
   };
 }
