From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nushellPlugins.hcl: init at 0.100.0
Date: Mon, 09 Dec 2024 09:29:34 +0000
Message-ID: <363512.patch.23a86e32b9fe@nixpkgs.nixlore.dev>
In-Reply-To: <363512@nixpkgs.nixlore.dev>
References: <363512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363512/commits/23a86e32b9fe6b821313ef7d8ec22aaf8b94383f
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix | 46 +++++++++++++++++--------
 pkgs/shells/nushell/plugins/hcl.nix     | 43 +++++++++++++++++++++++
 2 files changed, 75 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/shells/nushell/plugins/hcl.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index ada3fb0f1bcd..2b56ae781e1a 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -1,15 +1,33 @@
-{ lib, config, newScope, dbus, IOKit, CoreFoundation, Foundation, Security }:
+{
+  lib,
+  config,
+  newScope,
+  dbus,
+  IOKit,
+  CoreFoundation,
+  Foundation,
+  Security,
+}:
 
-lib.makeScope newScope (self: with self; {
-  gstat = callPackage ./gstat.nix { inherit Security; };
-  formats = callPackage ./formats.nix { inherit IOKit Foundation; };
-  polars = callPackage ./polars.nix { inherit IOKit Foundation; };
-  query = callPackage ./query.nix { inherit IOKit CoreFoundation; };
-  net = callPackage ./net.nix { inherit IOKit CoreFoundation; };
-  units = callPackage ./units.nix  { inherit IOKit Foundation; };
-  highlight = callPackage ./highlight.nix { inherit IOKit Foundation; };
-  dbus = callPackage ./dbus.nix { inherit dbus; nushell_plugin_dbus = self.dbus; };
-  skim = callPackage ./skim.nix { inherit IOKit CoreFoundation; };
-} // lib.optionalAttrs config.allowAliases {
-  regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
-})
+lib.makeScope newScope (
+  self:
+  with self;
+  {
+    gstat = callPackage ./gstat.nix { inherit Security; };
+    formats = callPackage ./formats.nix { inherit IOKit Foundation; };
+    polars = callPackage ./polars.nix { inherit IOKit Foundation; };
+    query = callPackage ./query.nix { inherit IOKit CoreFoundation; };
+    net = callPackage ./net.nix { inherit IOKit CoreFoundation; };
+    units = callPackage ./units.nix { inherit IOKit Foundation; };
+    highlight = callPackage ./highlight.nix { inherit IOKit Foundation; };
+    dbus = callPackage ./dbus.nix {
+      inherit dbus;
+      nushell_plugin_dbus = self.dbus;
+    };
+    skim = callPackage ./skim.nix { inherit IOKit CoreFoundation; };
+    hcl = callPackage ./hcl.nix { inherit IOKit CoreFoundation; };
+  }
+  // lib.optionalAttrs config.allowAliases {
+    regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
+  }
+)
diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
new file mode 100644
index 000000000000..747ddc9ba411
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/hcl.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  IOKit,
+  CoreFoundation,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nu_plugin_hcl";
+  version = "0.100.0";
+
+  src = fetchFromGitHub {
+    owner = "yethal";
+    repo = "nu_plugin_hcl";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Uj4zzRJ1MtUZBCGc1/wCdh7ZOqLHPQhpdVJBseQR1uE=";
+  };
+
+  cargoHash = "sha256-J4i4lDoXcwU5ecyXiHh/4wwQGqp+dkQkwFHsCr2oNFw=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    IOKit
+    CoreFoundation
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Nushell plugin for parsing Hashicorp Configuration Language files";
+    mainProgram = "nu_plugin_hcl";
+    homepage = "https://github.com/yethal/nu_plugin_hcl";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yethal ];
+    platforms = platforms.all;
+  };
+}
