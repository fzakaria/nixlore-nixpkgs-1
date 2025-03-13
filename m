From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos/akkoma: remove IFD
Date: Thu, 13 Mar 2025 03:18:51 +0000
Message-ID: <389421.patch.8902e5f16a53@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/8902e5f16a5340467204cf8b81758ab5e94417ac
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mikael Voss <mvs@nyantec.com>
---
 nixos/modules/services/web-apps/akkoma.nix | 28 +++++++++++-----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 3bdc9cc804ee..1b7cc0fa54c9 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -26,7 +26,6 @@ let
     substring
     versionOlder
 
-    fileContents
     readFile
 
     literalExpression
@@ -129,17 +128,18 @@ let
     in replaceSec' { };
 
   # Erlang/Elixir uses a somewhat special format for IP addresses
-  erlAddr = addr: fileContents
-    (pkgs.runCommand addr {
-      nativeBuildInputs = [ cfg.package.elixirPackage ];
-      code = ''
-        case :inet.parse_address('${addr}') do
-          {:ok, addr} -> IO.inspect addr
-          {:error, _} -> System.halt(65)
-        end
-      '';
-      passAsFile = [ "code" ];
-    } ''elixir "$codePath" >"$out"'');
+  erlAddr = addr:
+    let
+      isIPv4 = (lib.match "^([0-9]+\\.){3}[0-9]+$" addr) != null;
+    in
+    if isIPv4 then
+      "{${lib.concatStringsSep "," (lib.splitString "." addr)}}"
+    else
+      let
+        inherit (lib.network.ipv6.fromString addr) address;
+        parsed = lib.map (x: "16#${x}") (lib.splitString ":" address);
+      in
+      "{${lib.concatStringsSep "," parsed}}";
 
   configFile = format.generate "config.exs"
     (replaceSec
@@ -327,11 +327,11 @@ let
         AKKOMA_CONFIG_PATH="''${RUNTIME_DIRECTORY%%:*}/config.exs" \
         ERL_EPMD_ADDRESS="${cfg.dist.address}" \
         ERL_EPMD_PORT="${toString cfg.dist.epmdPort}" \
-        ERL_FLAGS=${escapeShellArg (escapeShellArgs ([
+        ERL_FLAGS="${escapeShellArgs ([
           "-kernel" "inet_dist_use_interface" (erlAddr cfg.dist.address)
           "-kernel" "inet_dist_listen_min" (toString cfg.dist.portMin)
           "-kernel" "inet_dist_listen_max" (toString cfg.dist.portMax)
-        ] ++ cfg.dist.extraFlags))} \
+        ] ++ cfg.dist.extraFlags)}" \
         RELEASE_COOKIE="$(<"''${RUNTIME_DIRECTORY%%:*}/cookie")" \
         RELEASE_NAME="akkoma" \
           exec "${cfg.package}/bin/$(basename "$0")" "$@"
