From: "Nico Jensch" <root@dr460nf1r3.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firedragon: init at 11.20.0-1
Date: Sun, 04 Aug 2024 13:22:11 +0000
Message-ID: <332242.patch.b72471ad1126@nixpkgs.nixlore.dev>
In-Reply-To: <332242@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242/commits/b72471ad1126d0373177684afc55471286dd12fb
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   1 +
 .../browsers/firedragon/default.nix           | 109 ++++++++++++++++++
 .../networking/browsers/firedragon/update.nix |  64 ++++++++++
 .../browsers/firedragon/version.json          |  11 ++
 pkgs/top-level/all-packages.nix               |   7 ++
 5 files changed, 192 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/firedragon/default.nix
 create mode 100644 pkgs/applications/networking/browsers/firedragon/update.nix
 create mode 100644 pkgs/applications/networking/browsers/firedragon/version.json

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 478a9964f46a..56bdab8fa57b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -330,6 +330,7 @@ in {
   ferretdb = handleTest ./ferretdb.nix {};
   filesender = handleTest ./filesender.nix {};
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
+  firedragon = handleTest ./firefox.nix { firefoxPackage = pkgs.firedragon; };
   firefly-iii = handleTest ./firefly-iii.nix {};
   firefly-iii-data-importer = handleTest ./firefly-iii-data-importer.nix {};
   firefox = handleTest ./firefox.nix { firefoxPackage = pkgs.firefox; };
diff --git a/pkgs/applications/networking/browsers/firedragon/default.nix b/pkgs/applications/networking/browsers/firedragon/default.nix
new file mode 100644
index 000000000000..b2897b08aa25
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firedragon/default.nix
@@ -0,0 +1,109 @@
+{
+  buildMozillaMach,
+  callPackage,
+  fetchFromGitLab,
+  fetchurl,
+  lib,
+  nixosTests,
+  pkgs,
+  python311,
+  stdenv,
+}:
+let
+  current = lib.trivial.importJSON ./version.json;
+  packageVersion = current.firedragonSource.version;
+  version = current.firefoxVersion;
+
+  settings = fetchFromGitLab {
+    owner = "garuda-linux/firedragon";
+    repo = "settings";
+    fetchSubmodules = false;
+    inherit (current.firedragonSettings) rev hash;
+  };
+in
+(
+  (buildMozillaMach rec {
+    pname = "firedragon";
+    applicationName = "FireDragon";
+    binaryName = "firedragon";
+    branding = "browser/branding/firedragon";
+    requireSigning = false;
+    allowAddonSideload = true;
+
+    inherit packageVersion version;
+
+    src = fetchurl {
+      url = "https://gitlab.com/api/v4/projects/55893651/packages/generic/firedragon/${packageVersion}/firedragon-v${packageVersion}.source.tar.zst";
+      inherit (current.firedragonSource) hash;
+    };
+
+    updateScript = callPackage ./update.nix { };
+
+    tests = {
+      inherit (nixosTests) firedragon;
+    };
+
+    extraConfigureFlags = [
+      "--disable-debug-js-modules"
+      "--disable-debug-symbols"
+      "--disable-default-browser-agent"
+      "--disable-gpsd"
+      "--disable-rust-tests"
+      "--disable-warnings-as-errors"
+      "--disable-webspeech"
+      "--enable-bundled-fonts"
+      "--enable-jxl"
+      "--enable-private-components"
+      "--enable-proxy-bypass-protection"
+      "--with-app-name=${pname}"
+      "--with-app-basename=${applicationName}"
+      "--with-unsigned-addon-scopes=app,system"
+    ];
+
+    extraNativeBuildInputs = [ pkgs.zstd ];
+
+    extraPassthru = {
+      extraPrefsFiles = [ "${settings}/firedragon.cfg" ];
+      extraPoliciesFiles = [ "${settings}/distribution/policies.json" ];
+    };
+
+    meta = {
+      badPlatforms = lib.platforms.darwin;
+      description = "Floorp fork build using custom branding & settings";
+      homepage = "https://gitlab.com/garuda-linux/firedragon";
+      license = lib.licenses.mpl20;
+      maintainers = with lib; [ maintainers.dr460nf1r3 ];
+      broken = stdenv.buildPlatform.is32bit;
+      # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+      # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+      maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+      platforms = lib.platforms.unix;
+      mainProgram = "firedragon";
+    };
+  }).override
+  {
+    crashreporterSupport = false;
+    enableOfficialBranding = false;
+    pgoSupport = true;
+    privacySupport = true;
+    python3 = python311;
+    webrtcSupport = true;
+  }
+).overrideAttrs
+  {
+    MOZ_APP_REMOTINGNAME = "firedragon";
+    MOZ_CRASHREPORTER = "";
+    MOZ_DATA_REPORTING = "";
+    MOZ_SERVICES_HEALTHREPORT = "";
+    MOZ_TELEMETRY_REPORTING = "";
+    OPT_LEVEL = "3";
+    RUSTC_OPT_LEVEL = "3";
+
+    # Upstream already includes some of the bugfix patches that are applied by
+    # `buildMozillaMach`. Pick out only the relevant ones for Floorp and override
+    # the list here.
+    patches = [
+      ../firefox/env_var_for_system_dir-ff111.patch
+      ../firefox/no-buildconfig-ffx121.patch
+    ];
+  }
diff --git a/pkgs/applications/networking/browsers/firedragon/update.nix b/pkgs/applications/networking/browsers/firedragon/update.nix
new file mode 100644
index 000000000000..651e0b22ad27
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firedragon/update.nix
@@ -0,0 +1,64 @@
+{
+  coreutils,
+  curl,
+  findutils,
+  git,
+  gnugrep,
+  gnused,
+  jq,
+  lib,
+  moreutils,
+  nix,
+  nix-prefetch-git,
+  writeShellScript,
+  ...
+}:
+let
+  path = lib.makeBinPath [
+    coreutils
+    curl
+    findutils
+    git
+    gnugrep
+    gnused
+    jq
+    moreutils
+    nix
+    nix-prefetch-git
+  ];
+in
+writeShellScript "update-firedragon" ''
+  set -euo pipefail
+  PATH=${path}
+
+  srcJson=pkgs/firedragon/version.json
+  localVer=$(jq -r .firedragonSource.version <$srcJson)
+
+  latestVer=$(curl -s https://gitlab.com/api/v4/projects/55893651/releases/ | jq '.[0].tag_name' -r | sed 's/v//g')
+
+  if [ "$localVer" == "$latestVer" ]; then
+    exit 0
+  fi
+
+  # FireDragon doesn't expose this information, instead writing its own version to this file
+  firefoxVersion=$(curl -s https://raw.githubusercontent.com/Floorp-Projects/Floorp/ESR128/browser/config/version.txt)
+
+  latestSha256=$(nix-prefetch-url --type sha256 "https://gitlab.com/api/v4/projects/55893651/packages/generic/firedragon/$latestVer/firedragon-v$latestVer.source.tar.zst")
+  latestHash=$(nix-hash --to-sri --type sha256 "$latestSha256")
+
+  firedragonRepo=$(nix-prefetch-git --fetch-submodules --quiet 'https://gitlab.com/garuda-linux/firedragon/settings.git')
+  firedragonRev=$(echo "$firedragonRepo" | jq -r .rev)
+  firedragonHash=$(echo "$firedragonRepo" | jq -r .hash)
+
+  jq \
+    --arg firefoxVersion "$firefoxVersion" \
+    --arg latestVer "$latestVer" --arg latestHash "$latestHash" \
+    --arg firedragonRev "$firedragonRev" --arg firedragonHash "$firedragonHash" \
+    ".firefoxVersion = \$firefoxVersion |\
+    .firedragonSource.version = \$latestVer | .firedragonSource.hash = \$latestHash |\
+    .firedragonSettings.rev = \$firedragonRev | .firedragonSettings.hash = \$firedragonHash" \
+    "$srcJson" | sponge $srcJson
+
+  git add $srcJson
+  git commit -m "firedragon: $localVer -> $latestVer"
+''
diff --git a/pkgs/applications/networking/browsers/firedragon/version.json b/pkgs/applications/networking/browsers/firedragon/version.json
new file mode 100644
index 000000000000..883cbb174c01
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firedragon/version.json
@@ -0,0 +1,11 @@
+{
+  "firefoxVersion": "128.5.0",
+  "firedragonSource": {
+    "version": "11.20.0-1",
+    "hash": "sha256-8u5H8ZmcABDQmaS1acmEohD7RM5icrGXnthm7bMHZeo="
+  },
+  "firedragonSettings": {
+    "rev": "a7dd838657e800be0cba9b2c63296717cb5da2b3",
+    "hash": "sha256-1SpS9McvbpYSQc8eyhzTMY+5CJQ3stzYtTOeQV4rVW4="
+  }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55968eed1355..22d23910d8c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29218,6 +29218,13 @@ with pkgs;
     libName = "librewolf";
   };
 
+  firedragon-unwrapped = callPackage ../applications/networking/browsers/firedragon {};
+
+  firedragon = wrapFirefox firedragon-unwrapped {
+    inherit (firedragon-unwrapped) extraPrefsFiles extraPoliciesFiles;
+    libName = "firedragon";
+  };
+
   firefox_decrypt = python3Packages.callPackage ../tools/security/firefox_decrypt { };
 
   flac = callPackage ../applications/audio/flac { };
