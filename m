From: "Danila Danko" <br4ch1st0chr0n3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat: add test for nonEmptyListOf submodule
Date: Mon, 29 Jan 2024 19:31:43 +0000
Message-ID: <284829.patch.7dea495d34f6@nixpkgs.nixlore.dev>
In-Reply-To: <284829@nixpkgs.nixlore.dev>
References: <284829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284829/commits/7dea495d34f6ae7a82d676bfbb4ec8d90587784c
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                                 | 1 +
 lib/tests/modules/error-nonEmptyListOf-submodule.nix | 7 +++++++
 2 files changed, 8 insertions(+)
 create mode 100644 lib/tests/modules/error-nonEmptyListOf-submodule.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index a90ff4ad9a2f..0755670c5987 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -101,6 +101,7 @@ checkConfigError 'It seems as if you.re trying to declare an option by placing i
 checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.nest.wrong2 ./error-mkOption-in-config.nix
 checkConfigError 'The option .sub.wrong2. does not exist. Definition values:' config.sub ./error-mkOption-in-submodule-config.nix
 checkConfigError '.*This can happen if you e.g. declared your options in .types.submodule.' config.sub ./error-mkOption-in-submodule-config.nix
+checkConfigError '.*A definition for option .bad. is not of type .non-empty .list of .submodule...\.' config.bad ./error-nonEmptyListOf-submodule.nix
 
 # types.pathInStore
 checkConfigOutput '".*/store/0lz9p8xhf89kb1c1kk6jxrzskaiygnlh-bash-5.2-p15.drv"' config.pathInStore.ok1 ./types.nix
diff --git a/lib/tests/modules/error-nonEmptyListOf-submodule.nix b/lib/tests/modules/error-nonEmptyListOf-submodule.nix
new file mode 100644
index 000000000000..1189e8891560
--- /dev/null
+++ b/lib/tests/modules/error-nonEmptyListOf-submodule.nix
@@ -0,0 +1,7 @@
+{ lib, ... }:
+{
+  options.bad = lib.mkOption {
+    type = lib.types.nonEmptyListOf (lib.types.submodule { });
+    default = [ ];
+  };
+}
