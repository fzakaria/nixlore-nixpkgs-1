From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] home-assistant.python.pkgs.hass-web-proxy-lib: disable failing test
Date: Fri, 02 May 2025 15:57:16 +0000
Message-ID: <403659.patch.df5deba2dd85@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/df5deba2dd85819b619b2bb41454900816dd7743
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hass-web-proxy-lib/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
index 0cb298e48d68..63fbf61f6599 100644
--- a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
@@ -55,6 +55,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # https://github.com/dermotduffy/hass-web-proxy-lib/issues/65
+    "test_proxy_view_aiohttp_read_error"
+  ];
+
   pythonImportsCheck = [
     "hass_web_proxy_lib"
   ];
