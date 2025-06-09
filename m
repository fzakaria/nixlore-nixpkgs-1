From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.discord-rpc: init at 5.1
Date: Mon, 09 Jun 2025 00:32:43 +0000
Message-ID: <415147.patch.9d83bd0f729a@nixpkgs.nixlore.dev>
In-Reply-To: <415147@nixpkgs.nixlore.dev>
References: <415147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415147/commits/9d83bd0f729ad7002a1d03545d84ff3349cf0181
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/discord-rpc/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/discord-rpc/default.nix

diff --git a/pkgs/development/python-modules/discord-rpc/default.nix b/pkgs/development/python-modules/discord-rpc/default.nix
new file mode 100644
index 000000000000..653c17da99a6
--- /dev/null
+++ b/pkgs/development/python-modules/discord-rpc/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "discord-rpc";
+  version = "5.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "discord_rpc";
+    hash = "sha256-y26HRewGV9G+rjTYfD5xgCUdze9n+reL1aqg5DcIxGg=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "discordrpc" ];
+
+  meta = {
+    description = "Python wrapper for the Discord RPC API";
+    homepage = "https://github.com/Senophyx/Discord-RPC";
+    changelog = "https://senophyx.id/projects/discord-rpc/#change-logs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nilathedragon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6aac78daecee..070e44d4569c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3559,6 +3559,8 @@ self: super: with self; {
 
   discogs-client = callPackage ../development/python-modules/discogs-client { };
 
+  discord-rpc = callPackage ../development/python-modules/discord-rpc { };
+
   discordpy = callPackage ../development/python-modules/discordpy { };
 
   discovery30303 = callPackage ../development/python-modules/discovery30303 { };
