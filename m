From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: fix the wrapper to prepend PYTHONPATH and to include default radio blocks in GRC_BLOCKS_PATH
Date: Sun, 04 Aug 2024 01:47:45 +0000
Message-ID: <332138.patch.86126716c2ee@nixpkgs.nixlore.dev>
In-Reply-To: <332138@nixpkgs.nixlore.dev>
References: <332138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332138/commits/86126716c2ee79a66d47847efc0849a2bdd646ba
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index f468aadb27b5..49ab42d55971 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -75,6 +75,7 @@ let
   pname = unwrapped.pname + "-wrapped";
   inherit (unwrapped) version;
   makeWrapperArgs = builtins.concatStringsSep " " ([
+      "--prefix" "PYTHONPATH" ":" "${pythonEnv}/${pythonEnv.sitePackages}"
   ]
     # Emulating wrapGAppsHook3 & wrapQtAppsHook working together
     ++ lib.optionals (
@@ -111,7 +112,7 @@ let
       ]}"
     ]
     ++ lib.optionals (extraPackages != []) [
-      "--prefix" "GRC_BLOCKS_PATH" ":" "${lib.makeSearchPath "share/gnuradio/grc/blocks" extraPackages}"
+      "--prefix" "GRC_BLOCKS_PATH" ":" "${lib.makeSearchPath "share/gnuradio/grc/blocks" ([unwrapped] ++ extraPackages)}"
     ]
     ++ lib.optionals (extraSoapySdrPackages != []) [
       "--prefix" "SOAPY_SDR_PLUGIN_PATH" ":" "${lib.makeSearchPath
