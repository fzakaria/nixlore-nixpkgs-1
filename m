From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-plugin-pijul: init at 0.1.4
Date: Sun, 24 Mar 2024 18:10:25 +0000
Message-ID: <298698.patch.7f17e857c2e4@nixpkgs.nixlore.dev>
In-Reply-To: <298698@nixpkgs.nixlore.dev>
References: <298698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298698/commits/7f17e857c2e4094036e0cbe8ac6b78d0235e220f
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-plugin-pijul/package.nix | 90 ++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-plugin-pijul/package.nix

diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
new file mode 100644
index 000000000000..0b78c43ba6f1
--- /dev/null
+++ b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+  pkg-config,
+  boost,
+  howard-hinnant-date,
+  nix,
+
+  # for tests
+  runCommand,
+  pijul,
+  nixVersions,
+  nix-plugin-pijul,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix-plugin-pijul";
+  version = "0.1.4";
+
+  src = fetchzip {
+    url = "https://dblsaiko.net/pub/nix-plugin-pijul/nix-plugin-pijul-${finalAttrs.version}.tar.gz";
+    hash = "sha256-X25tFqcAgNWmkMxbfXGx8KJ25BV6sFWAQM9NvjQeSmQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    howard-hinnant-date
+    nix
+  ];
+
+  passthru.tests = let
+    localRepoCheck = nix:
+      runCommand "localRepoCheck-${nix.name}"
+      {
+        nativeBuildInputs = [
+          pijul
+          nix
+        ];
+      }
+      ''
+        export HOME=$(mktemp -d)
+        export EDITOR=true
+        pijul identity new --no-link --no-prompt --display-name 'Test User' --email 'test@example.com'
+
+        pijul init repo
+        cd repo
+
+        echo "it works" > foo
+        pijul add foo
+        pijul record --message 'Add foo'
+
+        output=$(
+          nix \
+            --option plugin-files ${nix-plugin-pijul.override {inherit nix;}}/lib/nix/plugins/pijul.so \
+            --extra-experimental-features 'nix-command flakes' \
+            eval --impure --raw --expr "builtins.readFile ((builtins.fetchTree \"pijul+file://$PWD\") + \"/foo\")"
+        )
+
+        echo $output
+
+        [[ "$output" = "it works" ]]
+
+        mkdir $out
+      '';
+  in {
+    stable = localRepoCheck nixVersions.stable;
+    latest = localRepoCheck nixVersions.latest;
+    git = localRepoCheck nixVersions.git;
+    nix_2_18 = localRepoCheck nixVersions.nix_2_18;
+    nix_2_19 = localRepoCheck nixVersions.nix_2_19;
+    nix_2_20 = localRepoCheck nixVersions.nix_2_20;
+    nix_2_21 = localRepoCheck nixVersions.nix_2_21;
+    nix_2_22 = localRepoCheck nixVersions.nix_2_22;
+    nix_2_23 = localRepoCheck nixVersions.nix_2_23;
+  };
+
+  meta = {
+    description = "Plugin to add Pijul support to the Nix package manager";
+    homepage = "https://nest.pijul.com/dblsaiko/nix-plugin-pijul";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [lib.maintainers.dblsaiko];
+    platforms = lib.platforms.unix;
+  };
+})
