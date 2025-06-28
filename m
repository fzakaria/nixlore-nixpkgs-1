From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.dns: init at 4.0.2
Date: Sat, 28 Jun 2025 22:46:28 +0000
Message-ID: <420874.patch.a3e676921477@nixpkgs.nixlore.dev>
In-Reply-To: <420874@nixpkgs.nixlore.dev>
References: <420874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420874/commits/a3e676921477abc20e37026b86945bf318649469
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix |  1 +
 pkgs/shells/nushell/plugins/dns.nix     | 34 +++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/dns.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index df15b6aadd15..d10fe37ac1f9 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -58,6 +58,7 @@ lib.makeScope newScope (
         skim = callPackage ./skim.nix { };
         semver = callPackage ./semver.nix { };
         hcl = callPackage ./hcl.nix { };
+        dns = callPackage ./dns.nix { };
       }
       // lib.optionalAttrs config.allowAliases {
         regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
diff --git a/pkgs/shells/nushell/plugins/dns.nix b/pkgs/shells/nushell/plugins/dns.nix
new file mode 100644
index 000000000000..11a0f5c94d0e
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/dns.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_dns";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "dead10ck";
+    repo = "nu_plugin_dns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EVBH+l2/cntvKXT/JYqUGeQq4FpDpB4jpLtHUnhlVh0=";
+  };
+
+  cargoHash = "sha256-oJqPE/ZJ7WZK1bmx50EnyC32IdvmmpiEH6azA4JqchQ=";
+
+  # tests need filesystem actions that are not possible inside build sandbox
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for dns queries";
+    mainProgram = "nu_plugin_dns";
+    homepage = "https://github.com/dead10ck/nu_plugin_dns";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ timon ];
+    platforms = lib.platforms.linux;
+  };
+})
