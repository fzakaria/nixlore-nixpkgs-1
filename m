From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aliases: convert aliases from before 2024-05 to warn
Date: Fri, 29 Nov 2024 00:16:02 +0000
Message-ID: <360013.patch.115a7232828d@nixpkgs.nixlore.dev>
In-Reply-To: <360013@nixpkgs.nixlore.dev>
References: <360013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360013/commits/115a7232828d607536653862a2183386ee9da3b4
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regex:

    ([\w\-_]+) = ([\w\-_]+); # Added 202[0-3]-\d+-\d+$
    ([\w\-_]+) = ([\w\-_]+); # Added 2024-0?[1-4]-\d+$

Replacement:

    $1 = lib.warn "'$1' has been renamed to/replaced by '$2'" $2; # Converted to warn 2024-11-28
---
 pkgs/top-level/aliases.nix | 358 ++++++++++++++++++-------------------
 1 file changed, 179 insertions(+), 179 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e4ff2d475eeb..57ef519b412f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -66,8 +66,8 @@ mapAliases {
 
   ### A ###
 
-  AusweisApp2 = ausweisapp; # Added 2023-11-08
-  a4term = a4; # Added 2023-10-06
+  AusweisApp2 = lib.warn "'AusweisApp2' has been renamed to/replaced by 'ausweisapp'" ausweisapp; # Converted to warn 2024-11-28
+  a4term = lib.warn "'a4term' has been renamed to/replaced by 'a4'" a4; # Converted to warn 2024-11-28
   acorn = throw "acorn has been removed as the upstream project was archived"; # Added 2024-04-27
   acousticbrainz-client = throw "acousticbrainz-client has been removed since the AcousticBrainz project has been shut down"; # Added 2024-06-04
   adtool = throw "'adtool' has been removed, as it was broken and unmaintained";
@@ -111,11 +111,11 @@ mapAliases {
   ao = libfive; # Added 2024-10-11
   apacheKafka_3_5 = throw "apacheKafka_2_8 through _3_5 have been removed from nixpkgs as outdated"; # Added 2024-06-13
   antimicroX = throw "'antimicroX' has been renamed to/replaced by 'antimicrox'"; # Converted to throw 2024-10-17
-  appthreat-depscan = dep-scan; # Added 2024-04-10
+  appthreat-depscan = lib.warn "'appthreat-depscan' has been renamed to/replaced by 'dep-scan'" dep-scan; # Converted to warn 2024-11-28
   arcanist = throw "arcanist was removed as phabricator is not supported and does not accept fixes"; # Added 2024-06-07
-  aria = aria2; # Added 2024-03-26
+  aria = lib.warn "'aria' has been renamed to/replaced by 'aria2'" aria2; # Converted to warn 2024-11-28
   armcord = throw "ArmCord was renamed to legcord by the upstream developers. Action is required to migrate configurations between the two applications. Please see this PR for more details: https://github.com/NixOS/nixpkgs/pull/347971"; # Added 2024-10-11
-  aseprite-unfree = aseprite; # Added 2023-08-26
+  aseprite-unfree = lib.warn "'aseprite-unfree' has been renamed to/replaced by 'aseprite'" aseprite; # Converted to warn 2024-11-28
   atlassian-bamboo = throw "Atlassian software has been removed, as support for the Atlassian Server products ended in February 2024 and there was insufficient interest in maintaining the Atlassian Data Center replacements"; # Added 2024-11-02
   atlassian-confluence = throw "Atlassian software has been removed, as support for the Atlassian Server products ended in February 2024 and there was insufficient interest in maintaining the Atlassian Data Center replacements"; # Added 2024-11-02
   atlassian-crowd = throw "Atlassian software has been removed, as support for the Atlassian Server products ended in February 2024 and there was insufficient interest in maintaining the Atlassian Data Center replacements"; # Added 2024-11-02
@@ -126,7 +126,7 @@ mapAliases {
   authy = throw "'authy' has been removed since it reached end of life"; # Added 2024-04-19
   avldrums-lv2 = throw "'avldrums-lv2' has been renamed to/replaced by 'x42-avldrums'"; # Converted to throw 2024-10-17
   avrlibcCross = avrlibc; # Added 2024-09-06
-  awesome-4-0 = awesome; # Added 2022-05-05
+  awesome-4-0 = lib.warn "'awesome-4-0' has been renamed to/replaced by 'awesome'" awesome; # Converted to warn 2024-11-28
   aws-env = throw "aws-env has been removed as the upstream project was unmaintained"; # Added 2024-06-11
   aws-google-auth = throw "aws-google-auth has been removed as the upstream project was unmaintained"; # Added 2024-07-31
 
@@ -142,15 +142,15 @@ mapAliases {
   bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
   bitcoin-unlimited = throw "bitcoin-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
   bitcoind-unlimited = throw "bitcoind-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
-  bird2 = bird; # Added 2022-02-21
+  bird2 = lib.warn "'bird2' has been renamed to/replaced by 'bird'" bird; # Converted to warn 2024-11-28
   bisq-desktop = throw "bisq-desktop has been removed because OpenJFX 11 was removed"; # Added 2024-11-17
-  bitwarden = bitwarden-desktop; # Added 2024-02-25
+  bitwarden = lib.warn "'bitwarden' has been renamed to/replaced by 'bitwarden-desktop'" bitwarden-desktop; # Converted to warn 2024-11-28
   blender-with-packages = args:
     lib.warn "blender-with-packages is deprecated in favor of blender.withPackages, e.g. `blender.withPackages(ps: [ ps.foobar ])`"
       (blender.withPackages (_: args.packages)).overrideAttrs
       (lib.optionalAttrs (args ? name) { pname = "blender-" + args.name; }); # Added 2023-10-30
   bless = throw "'bless' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'imhex' or 'ghex' instead"; # Added 2024-09-15
-  blockbench-electron = blockbench; # Added 2024-03-16
+  blockbench-electron = lib.warn "'blockbench-electron' has been renamed to/replaced by 'blockbench'" blockbench; # Converted to warn 2024-11-28
   bloom = throw "'bloom' has been removed because it was unmaintained upstream."; # Added 2024-11-02
   bmap-tools = bmaptool; # Added 2024-08-05
   boost175 = throw "Boost 1.75 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2024-11-24
@@ -188,11 +188,11 @@ mapAliases {
   calligra = kdePackages.calligra; # Added 2024-09-27
   callPackage_i686 = pkgsi686Linux.callPackage;
   cask = emacs.pkgs.cask; # Added 2022-11-12
-  canonicalize-jars-hook = stripJavaArchivesHook; # Added 2024-03-17
+  canonicalize-jars-hook = lib.warn "'canonicalize-jars-hook' has been renamed to/replaced by 'stripJavaArchivesHook'" stripJavaArchivesHook; # Converted to warn 2024-11-28
   cargo-deps = throw "cargo-deps has been removed as the repository is deleted"; # Added 2024-04-09
   cargo-espflash = espflash;
   cawbird = throw "cawbird has been abandoned upstream and is broken anyways due to Twitter closing its API";
-  certmgr-selfsigned = certmgr; # Added 2023-11-30
+  certmgr-selfsigned = lib.warn "'certmgr-selfsigned' has been renamed to/replaced by 'certmgr'" certmgr; # Converted to warn 2024-11-28
   challenger = taler-challenger; # Added 2024-09-04
   check_smartmon = nagiosPlugins.check_smartmon; # Added 2024-05-03
   check_systemd = nagiosPlugins.check_systemd; # Added 2024-05-03
@@ -206,12 +206,12 @@ mapAliases {
   check-wmiplus = nagiosPlugins.check_wmi_plus; # Added 2024-05-03
   checkSSLCert = nagiosPlugins.check_ssl_cert; # Added 2024-05-03
   chiaki4deck = chiaki-ng; # Added 2024-08-04
-  chocolateDoom = chocolate-doom; # Added 2023-05-01
+  chocolateDoom = lib.warn "'chocolateDoom' has been renamed to/replaced by 'chocolate-doom'" chocolate-doom; # Converted to warn 2024-11-28
   ChowCentaur = chow-centaur; # Added 2024-06-12
   ChowPhaser = chow-phaser; # Added 2024-06-12
   ChowKick = chow-kick; # Added 2024-06-12
   CHOWTapeModel = chow-tape-model; # Added 2024-06-12
-  chrome-gnome-shell = gnome-browser-connector; # Added 2022-07-27
+  chrome-gnome-shell = lib.warn "'chrome-gnome-shell' has been renamed to/replaced by 'gnome-browser-connector'" gnome-browser-connector; # Converted to warn 2024-11-28
   cinnamon = throw "The cinnamon scope has been removed and all packages have been moved to the top-level"; # Added 2024-11-25
   cloog = throw "cloog has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   cloog_0_18_0 = throw "cloog_0_18_0 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
@@ -221,17 +221,17 @@ mapAliases {
   inherit (libsForQt5.mauiPackages) clip; # added 2022-05-17
   clwrapperFunction = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   CoinMP = coinmp; # Added 2024-06-12
-  collada-dom = opencollada; # added 2024-02-21
+  collada-dom = lib.warn "'collada-dom' has been renamed to/replaced by 'opencollada'" opencollada; # Converted to warn 2024-11-28
   colorpicker = throw "'colorpicker' has been removed due to lack of maintenance upstream. Consider using 'xcolor', 'gcolor3', 'eyedropper' or 'gpick' instead"; # Added 2024-10-19
   coriander = throw "'coriander' has been removed because it depends on GNOME 2 libraries"; # Added 2024-06-27
   corretto19 = throw "Corretto 19 was removed as it has reached its end of life"; # Added 2024-08-01
   cosmic-tasks = tasks; # Added 2024-07-04
   cpp-ipfs-api = cpp-ipfs-http-client; # Project has been renamed. Added 2022-05-15
-  crispyDoom = crispy-doom; # Added 2023-05-01
+  crispyDoom = lib.warn "'crispyDoom' has been renamed to/replaced by 'crispy-doom'" crispy-doom; # Converted to warn 2024-11-28
   crossLibcStdenv = stdenvNoLibc; # Added 2024-09-06
   clash-geoip = throw "'clash-geoip' has been removed. Consider using 'dbip-country-lite' instead."; # added 2024-10-19
   clash-verge = throw "'clash-verge' has been removed, as it was broken and unmaintained. Consider using 'clash-verge-rev' or 'clash-nyanpasu' instead"; # Added 2024-09-17
-  clasp = clingo; # added 2022-12-22
+  clasp = lib.warn "'clasp' has been renamed to/replaced by 'clingo'" clingo; # Converted to warn 2024-11-28
   claws-mail-gtk3 = throw "'claws-mail-gtk3' has been renamed to/replaced by 'claws-mail'"; # Converted to throw 2024-10-17
   cockroachdb-bin = cockroachdb; # 2024-03-15
   codimd = throw "'codimd' has been renamed to/replaced by 'hedgedoc'"; # Converted to throw 2024-10-17
@@ -244,7 +244,7 @@ mapAliases {
   cudaPackages_10_1 = throw "CUDA 10.1 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
   cudaPackages_10_2 = throw "CUDA 10.2 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
   cudaPackages_10 = throw "CUDA 10 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
-  cups-kyodialog3 = cups-kyodialog; # Added 2022-11-12
+  cups-kyodialog3 = lib.warn "'cups-kyodialog3' has been renamed to/replaced by 'cups-kyodialog'" cups-kyodialog; # Converted to warn 2024-11-28
   cvs_fast_export = throw "'cvs_fast_export' has been renamed to/replaced by 'cvs-fast-export'"; # Converted to throw 2024-10-17
 
   # these are for convenience, not for backward compat and shouldn't expire
@@ -292,29 +292,29 @@ mapAliases {
   dnscrypt-wrapper = throw "dnscrypt-wrapper was removed because it has been effectively unmaintained since 2018. Use DNSCcrypt support in dnsdist instead"; # Added 2024-09-14
   docear = throw "Docear was removed because it was unmaintained upstream. JabRef, Zotero, or Mendeley are potential replacements."; # Added 2024-11-02
   docker-compose_1 = throw "'docker-compose_1' has been removed because it has been unmaintained since May 2021. Use docker-compose instead."; # Added 2024-07-29
-  docker-distribution = distribution; # Added 2023-12-26
-  dolphin-emu-beta = dolphin-emu; # Added 2023-02-11
+  docker-distribution = lib.warn "'docker-distribution' has been renamed to/replaced by 'distribution'" distribution; # Converted to warn 2024-11-28
+  dolphin-emu-beta = lib.warn "'dolphin-emu-beta' has been renamed to/replaced by 'dolphin-emu'" dolphin-emu; # Converted to warn 2024-11-28
   dolphinEmu = throw "'dolphinEmu' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2024-10-17
   dolphinEmuMaster = throw "'dolphinEmuMaster' has been renamed to/replaced by 'dolphin-emu-beta'"; # Converted to throw 2024-10-17
-  dotty = scala_3; # Added 2023-08-20
+  dotty = lib.warn "'dotty' has been renamed to/replaced by 'scala_3'" scala_3; # Converted to warn 2024-11-28
   dotnet-netcore = throw "'dotnet-netcore' has been renamed to/replaced by 'dotnet-runtime'"; # Converted to throw 2024-10-17
   dotnet-sdk_2 = throw "'dotnet-sdk_2' has been renamed to/replaced by 'dotnetCorePackages.sdk_2_1'"; # Converted to throw 2024-10-17
   dotnet-sdk_3 = throw "'dotnet-sdk_3' has been renamed to/replaced by 'dotnetCorePackages.sdk_3_1'"; # Converted to throw 2024-10-17
   dotnet-sdk_5 = throw "'dotnet-sdk_5' has been renamed to/replaced by 'dotnetCorePackages.sdk_5_0'"; # Converted to throw 2024-10-17
   drush = throw "drush as a standalone package has been removed because it's no longer supported as a standalone tool";
-  dtv-scan-tables_linuxtv = dtv-scan-tables; # Added 2023-03-03
-  dtv-scan-tables_tvheadend = dtv-scan-tables; # Added 2023-03-03
-  du-dust = dust; # Added 2024-01-19
+  dtv-scan-tables_linuxtv = lib.warn "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'" dtv-scan-tables; # Converted to warn 2024-11-28
+  dtv-scan-tables_tvheadend = lib.warn "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'" dtv-scan-tables; # Converted to warn 2024-11-28
+  du-dust = lib.warn "'du-dust' has been renamed to/replaced by 'dust'" dust; # Converted to warn 2024-11-28
   dylibbundler = throw "'dylibbundler' has been renamed to/replaced by 'macdylibbundler'"; # Converted to throw 2024-10-17
 
   ### E ###
 
-  EBTKS = ebtks; # Added 2024-01-21
+  EBTKS = lib.warn "'EBTKS' has been renamed to/replaced by 'ebtks'" ebtks; # Converted to warn 2024-11-28
   eask = eask-cli; # Added 2024-09-05
   eboard = throw "'eboard' has been removed due to lack of maintenance upstream. Consider using 'kdePackages.knights' instead"; # Added 2024-10-19
   ec2_ami_tools = throw "'ec2_ami_tools' has been renamed to/replaced by 'ec2-ami-tools'"; # Converted to throw 2024-10-17
   ec2_api_tools = throw "'ec2_api_tools' has been renamed to/replaced by 'ec2-api-tools'"; # Converted to throw 2024-10-17
-  ec2-utils = amazon-ec2-utils; # Added 2022-02-01
+  ec2-utils = lib.warn "'ec2-utils' has been renamed to/replaced by 'amazon-ec2-utils'" amazon-ec2-utils; # Converted to warn 2024-11-28
 
   edUnstable = throw "edUnstable was removed; use ed instead"; # Added 2024-07-01
   elasticsearch7Plugins = elasticsearchPlugins;
@@ -322,19 +322,19 @@ mapAliases {
   # Electron
 
 
-  elixir_ls = elixir-ls; # Added 2023-03-20
+  elixir_ls = lib.warn "'elixir_ls' has been renamed to/replaced by 'elixir-ls'" elixir-ls; # Converted to warn 2024-11-28
 
   # Emacs
   emacs28-gtk2 = throw "emacs28-gtk2 was removed because GTK2 is EOL; migrate to emacs28{,-gtk3,-nox} or to more recent versions of Emacs."; # Added 2024-09-20
-  emacs28NativeComp = emacs28; # Added 2022-06-08
+  emacs28NativeComp = lib.warn "'emacs28NativeComp' has been renamed to/replaced by 'emacs28'" emacs28; # Converted to warn 2024-11-28
   emacs28Packages = throw "'emacs28Packages' has been renamed to/replaced by 'emacs28.pkgs'"; # Converted to throw 2024-10-17
   emacs28WithPackages = throw "'emacs28WithPackages' has been renamed to/replaced by 'emacs28.pkgs.withPackages'"; # Converted to throw 2024-10-17
-  emacsMacport = emacs-macport; # Added 2023-08-10
-  emacsNativeComp = emacs28NativeComp; # Added 2022-06-08
+  emacsMacport = lib.warn "'emacsMacport' has been renamed to/replaced by 'emacs-macport'" emacs-macport; # Converted to warn 2024-11-28
+  emacsNativeComp = lib.warn "'emacsNativeComp' has been renamed to/replaced by 'emacs28NativeComp'" emacs28NativeComp; # Converted to warn 2024-11-28
   emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
 
   EmptyEpsilon = empty-epsilon; # Added 2024-07-14
-  enyo-doom = enyo-launcher; # Added 2022-09-09
+  enyo-doom = lib.warn "'enyo-doom' has been renamed to/replaced by 'enyo-launcher'" enyo-launcher; # Converted to warn 2024-11-28
   epdfview = throw "'epdfview' has been removed due to lack of maintenance upstream. Consider using 'qpdfview' instead"; # Added 2024-10-19
   epoxy = throw "'epoxy' has been renamed to/replaced by 'libepoxy'"; # Converted to throw 2024-10-17
 
@@ -360,9 +360,9 @@ mapAliases {
   fahcontrol = throw "fahcontrol has been removed because the download is no longer available"; # added 2024-09-24
   fahviewer = throw "fahviewer has been removed because the download is no longer available"; # added 2024-09-24
   fam = throw "'fam' (aliased to 'gamin') has been removed as it is unmaintained upstream"; # Added 2024-04-19
-  faustStk = faustPhysicalModeling; # Added 2023-05-16
+  faustStk = lib.warn "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'" faustPhysicalModeling; # Converted to warn 2024-11-28
   fastnlo = throw "'fastnlo' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2024-10-17
-  fastnlo_toolkit = fastnlo-toolkit; # Added 2024-01-03
+  fastnlo_toolkit = lib.warn "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'" fastnlo-toolkit; # Converted to warn 2024-11-28
   fcitx5-catppuccin = catppuccin-fcitx5; # Added 2024-06-19
   inherit (luaPackages) fennel; # Added 2022-09-24
   ferdi = throw "'ferdi' has been removed, upstream does not exist anymore and the package is insecure"; # Added 2024-08-22
@@ -377,27 +377,27 @@ mapAliases {
   fira-code-nerdfont = lib.warn "fira-code-nerdfont is redundant. Use nerd-fonts.fira-code instead." nerd-fonts.fira-code; # Added 2024-11-10
   firefox-esr-115 = throw "The Firefox 115 ESR series has reached its end of life. Upgrade to `firefox-esr` or `firefox-esr-128` instead.";
   firefox-esr-115-unwrapped = throw "The Firefox 115 ESR series has reached its end of life. Upgrade to `firefox-esr-unwrapped` or `firefox-esr-128-unwrapped` instead.";
-  firefox-wayland = firefox; # Added 2022-11-15
-  firmwareLinuxNonfree = linux-firmware; # Added 2022-01-09
-  fishfight = jumpy; # Added 2022-08-03
+  firefox-wayland = lib.warn "'firefox-wayland' has been renamed to/replaced by 'firefox'" firefox; # Converted to warn 2024-11-28
+  firmwareLinuxNonfree = lib.warn "'firmwareLinuxNonfree' has been renamed to/replaced by 'linux-firmware'" linux-firmware; # Converted to warn 2024-11-28
+  fishfight = lib.warn "'fishfight' has been renamed to/replaced by 'jumpy'" jumpy; # Converted to warn 2024-11-28
   fit-trackee = fittrackee; # added 2024-09-03
   flashrom-stable = flashprog;   # Added 2024-03-01
-  flatbuffers_2_0 = flatbuffers; # Added 2022-05-12
+  flatbuffers_2_0 = lib.warn "'flatbuffers_2_0' has been renamed to/replaced by 'flatbuffers'" flatbuffers; # Converted to warn 2024-11-28
   flutter313 = throw "flutter313 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-10-05
   flutter316 = throw "flutter316 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-10-05
   flutter322 = throw "flutter322 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-10-05
   flutter323 = throw "flutter323 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2024-10-05
   foldingathome = throw "'foldingathome' has been renamed to/replaced by 'fahclient'"; # Converted to throw 2024-10-17
-  forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
+  forgejo-actions-runner = lib.warn "'forgejo-actions-runner' has been renamed to/replaced by 'forgejo-runner'" forgejo-runner; # Converted to warn 2024-11-28
 
-  fractal-next = fractal; # added 2023-11-25
-  framework-system-tools = framework-tool; # added 2023-12-09
+  fractal-next = lib.warn "'fractal-next' has been renamed to/replaced by 'fractal'" fractal; # Converted to warn 2024-11-28
+  framework-system-tools = lib.warn "'framework-system-tools' has been renamed to/replaced by 'framework-tool'" framework-tool; # Converted to warn 2024-11-28
   francis = kdePackages.francis; # added 2024-07-13
   frostwire = throw "frostwire was removed, as it was broken due to reproducibility issues, use `frostwire-bin` package instead."; # added 2024-05-17
   fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
   fuse-common = throw "fuse-common was removed, because the udev rule was early included by systemd-udevd and the config is done by NixOS module `programs.fuse`"; # added 2024-09-29
   futuresql = libsForQt5.futuresql; # added 2023-11-11
-  fx_cast_bridge = fx-cast-bridge; # added 2023-07-26
+  fx_cast_bridge = lib.warn "'fx_cast_bridge' has been renamed to/replaced by 'fx-cast-bridge'" fx-cast-bridge; # Converted to warn 2024-11-28
 
 
   fcitx5-chinese-addons = libsForQt5.fcitx5-chinese-addons; # Added 2024-03-01
@@ -455,7 +455,7 @@ mapAliases {
   }; # Added 2021-01-14
 
   glew-egl = lib.warn "'glew-egl' is now provided by 'glew' directly" glew; # Added 2024-08-11
-  glfw-wayland = glfw; # Added 2024-04-19
+  glfw-wayland = lib.warn "'glfw-wayland' has been renamed to/replaced by 'glfw'" glfw; # Converted to warn 2024-11-28
   glfw-wayland-minecraft = glfw3-minecraft; # Added 2024-05-08
   glxinfo = mesa-demos; # Added 2024-07-04
   gmailieer = throw "'gmailieer' has been renamed to/replaced by 'lieer'"; # Converted to throw 2024-10-17
@@ -478,11 +478,11 @@ mapAliases {
   gnatcoll-db2ada   = gnatPackages.gnatcoll-db2ada; # Added 2024-02-25
   gnatinspect = gnatPackages.gnatinspect; # Added 2024-02-25
   gnome-dictionary = throw "'gnome-dictionary' has been removed as it has been archived upstream. Consider using 'wordbook' instead"; # Added 2024-09-14
-  gnome-firmware-updater = gnome-firmware; # added 2022-04-14
+  gnome-firmware-updater = lib.warn "'gnome-firmware-updater' has been renamed to/replaced by 'gnome-firmware'" gnome-firmware; # Converted to warn 2024-11-28
   gnome-hexgl = throw "'gnome-hexgl' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
-  gnome-passwordsafe = gnome-secrets; # added 2022-01-30
+  gnome-passwordsafe = lib.warn "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'" gnome-secrets; # Converted to warn 2024-11-28
   gnome_mplayer = throw "'gnome_mplayer' has been removed due to lack of maintenance upstream. Consider using 'celluloid' instead"; # Added 2024-09-14
-  gnome-resources = resources; # added 2023-12-10
+  gnome-resources = lib.warn "'gnome-resources' has been renamed to/replaced by 'resources'" resources; # Converted to warn 2024-11-28
 
   gmock = throw "'gmock' has been renamed to/replaced by 'gtest'"; # Converted to throw 2024-10-17
 
@@ -498,7 +498,7 @@ mapAliases {
   #godot
 
 
-  go-thumbnailer = thud; # Added 2023-09-21
+  go-thumbnailer = lib.warn "'go-thumbnailer' has been renamed to/replaced by 'thud'" thud; # Converted to warn 2024-11-28
   go-upower-notify = upower-notify; # Added 2024-07-21
   gpicview = throw "'gpicview' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'loupe', 'gthumb' or 'image-roll' instead"; # Added 2024-09-15
   gprbuild-boot = gnatPackages.gprbuild-boot; # Added 2024-02-25;
@@ -510,14 +510,14 @@ mapAliases {
   graylog-4_0 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
   graylog-4_3 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
   graylog-5_0 = throw "graylog 5.0.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.0.x to latest series."; # Added 2024-02-15
-  gringo = clingo; # added 2022-11-27
-  grub2_full = grub2; # Added 2022-11-18
+  gringo = lib.warn "'gringo' has been renamed to/replaced by 'clingo'" clingo; # Converted to warn 2024-11-28
+  grub2_full = lib.warn "'grub2_full' has been renamed to/replaced by 'grub2'" grub2; # Converted to warn 2024-11-28
   gtetrinet = throw "'gtetrinet' has been removed because it depends on GNOME 2 libraries"; # Added 2024-06-27
   gtk2fontsel = throw "'gtk2fontsel' has been removed due to lack of maintenance upstream. GTK now has a built-in font chooser so it's no longer needed for newer apps"; # Added 2024-10-19
-  gtkcord4 = dissent; # Added 2024-03-10
+  gtkcord4 = lib.warn "'gtkcord4' has been renamed to/replaced by 'dissent'" dissent; # Converted to warn 2024-11-28
   gtkperf = throw "'gtkperf' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
   guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years and accumulated many vulnerabilities"; # Added 2024-06-09
-  guile-disarchive = disarchive; # Added 2023-10-27
+  guile-disarchive = lib.warn "'guile-disarchive' has been renamed to/replaced by 'disarchive'" disarchive; # Converted to warn 2024-11-28
 
   ### H ###
 
@@ -531,7 +531,7 @@ mapAliases {
 
   ### I ###
 
-  i3-gaps = i3; # Added 2023-01-03
+  i3-gaps = lib.warn "'i3-gaps' has been renamed to/replaced by 'i3'" i3; # Converted to warn 2024-11-28
   ib-tws = throw "ib-tws has been removed from nixpkgs as it was broken"; # Added 2024-07-15
   ib-controller = throw "ib-controller has been removed from nixpkgs as it was broken"; # Added 2024-07-15
   imagemagick7Big = throw "'imagemagick7Big' has been renamed to/replaced by 'imagemagickBig'"; # Converted to throw 2024-10-17
@@ -544,10 +544,10 @@ mapAliases {
   index-fm = libsForQt5.mauiPackages.index; # added 2022-05-17
   inotifyTools = inotify-tools;
   inter-ui = throw "'inter-ui' has been renamed to/replaced by 'inter'"; # Converted to throw 2024-10-17
-  ipfs = kubo; # Added 2022-09-27
-  ipfs-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2022-09-27
-  ipfs-migrator-unwrapped = kubo-migrator-unwrapped; # Added 2022-09-27
-  ipfs-migrator = kubo-migrator; # Added 2022-09-27
+  ipfs = lib.warn "'ipfs' has been renamed to/replaced by 'kubo'" kubo; # Converted to warn 2024-11-28
+  ipfs-migrator-all-fs-repo-migrations = lib.warn "'ipfs-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'" kubo-fs-repo-migrations; # Converted to warn 2024-11-28
+  ipfs-migrator-unwrapped = lib.warn "'ipfs-migrator-unwrapped' has been renamed to/replaced by 'kubo-migrator-unwrapped'" kubo-migrator-unwrapped; # Converted to warn 2024-11-28
+  ipfs-migrator = lib.warn "'ipfs-migrator' has been renamed to/replaced by 'kubo-migrator'" kubo-migrator; # Converted to warn 2024-11-28
   iproute = throw "'iproute' has been renamed to/replaced by 'iproute2'"; # Converted to throw 2024-10-17
   irrlichtmt = throw "irrlichtmt has been removed because it was moved into the Minetest repo"; # Added 2024-08-12
   isl_0_11 = throw "isl_0_11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
@@ -560,8 +560,8 @@ mapAliases {
 
 
   jack2Full = throw "'jack2Full' has been renamed to/replaced by 'jack2'"; # Converted to throw 2024-10-17
-  jami-client-qt = jami-client; # Added 2022-11-06
-  jami-client = jami; # Added 2023-02-10
+  jami-client-qt = lib.warn "'jami-client-qt' has been renamed to/replaced by 'jami-client'" jami-client; # Converted to warn 2024-11-28
+  jami-client = lib.warn "'jami-client' has been renamed to/replaced by 'jami'" jami; # Converted to warn 2024-11-28
   jami-daemon = jami.daemon; # Added 2023-02-10
   javacard-devkit = throw "javacard-devkit was dropped due to having a dependency on the Oracle JDK, as well as being several years out-of-date."; # Added 2024-11-01
   jd-cli = throw "jd-cli has been removed due to upstream being unmaintained since 2019. Other Java decompilers in Nixpkgs include bytecode-viewer (GUI), cfr (CLI), and procyon (CLI)."; # Added 2024-10-30
@@ -581,16 +581,16 @@ mapAliases {
   # now kube3d/k3d will take it's place
   kube3d = k3d; # Added 2022-0705
   kafkacat = throw "'kafkacat' has been renamed to/replaced by 'kcat'"; # Converted to throw 2024-10-17
-  kak-lsp = kakoune-lsp; # Added 2024-04-01
+  kak-lsp = lib.warn "'kak-lsp' has been renamed to/replaced by 'kakoune-lsp'" kakoune-lsp; # Converted to warn 2024-11-28
   kargo = throw "kargo was removed as it is deprecated upstream and depends on the removed boto package"; # Added 2024-09-22
   kdbplus = throw "'kdbplus' has been removed from nixpkgs"; # Added 2024-05-06
   kdeconnect = throw "'kdeconnect' has been renamed to/replaced by 'plasma5Packages.kdeconnect-kde'"; # Converted to throw 2024-10-17
-  keepkey_agent = keepkey-agent; # added 2024-01-06
+  keepkey_agent = lib.warn "'keepkey_agent' has been renamed to/replaced by 'keepkey-agent'" keepkey-agent; # Converted to warn 2024-11-28
   kerberos = throw "'kerberos' has been renamed to/replaced by 'krb5'"; # Converted to throw 2024-10-17
   kexectools = throw "'kexectools' has been renamed to/replaced by 'kexec-tools'"; # Converted to throw 2024-10-17
   keyfinger = throw "keyfinder has been removed as it was abandoned upstream and did not build; consider using mixxx or keyfinder-cli"; # Addd 2024-08-25
   keysmith = throw "'keysmith' has been renamed to/replaced by 'libsForQt5.kdeGear.keysmith'"; # Converted to throw 2024-10-17
-  kgx = gnome-console; # Added 2022-02-19
+  kgx = lib.warn "'kgx' has been renamed to/replaced by 'gnome-console'" gnome-console; # Converted to warn 2024-11-28
   kibana7 = throw "Kibana 7.x has been removed from nixpkgs as it depends on an end of life Node.js version and received no maintenance in time."; # Added 2023-30-10
   kibana = kibana7;
   kio-admin = libsForQt5.kdeGear.kio-admin; # Added 2023-03-18
@@ -602,58 +602,58 @@ mapAliases {
   kramdown-rfc2629 = throw "'kramdown-rfc2629' has been renamed to/replaced by 'rubyPackages.kramdown-rfc2629'"; # Converted to throw 2024-10-17
   krb5Full = krb5;
   krita-beta = throw "'krita-beta' has been renamed to/replaced by 'krita'"; # Converted to throw 2024-10-17
-  kubei = kubeclarity; # Added 2023-05-20
+  kubei = lib.warn "'kubei' has been renamed to/replaced by 'kubeclarity'" kubeclarity; # Converted to warn 2024-11-28
   kubo-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2024-09-24
 
   ### L ###
 
   l3afpad = throw "'l3afpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-09-14
-  larynx = piper-tts; # Added 2023-05-09
+  larynx = lib.warn "'larynx' has been renamed to/replaced by 'piper-tts'" piper-tts; # Converted to warn 2024-11-28
   LASzip = laszip; # Added 2024-06-12
   LASzip2 = laszip_2; # Added 2024-06-12
   latinmodern-math = lmmath;
   leafpad = throw "'leafpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-10-19
-  ledger_agent = ledger-agent; # Added 2024-01-07
-  lfs = dysk; # Added 2023-07-03
+  ledger_agent = lib.warn "'ledger_agent' has been renamed to/replaced by 'ledger-agent'" ledger-agent; # Converted to warn 2024-11-28
+  lfs = lib.warn "'lfs' has been renamed to/replaced by 'dysk'" dysk; # Converted to warn 2024-11-28
   libAfterImage = throw "'libAfterImage' has been removed from nixpkgs, as it's no longer in development for a long time"; # Added 2024-06-01
   libav = throw "libav has been removed as it was insecure and abandoned upstream for over half a decade; please use FFmpeg"; # Added 2024-08-25
   libav_0_8 = libav; # Added 2024-08-25
   libav_11 = libav; # Added 2024-08-25
   libav_12 = libav; # Added 2024-08-25
   libav_all = libav; # Added 2024-08-25
-  libayatana-indicator-gtk3 = libayatana-indicator; # Added 2022-10-18
-  libayatana-appindicator-gtk3 = libayatana-appindicator; # Added 2022-10-18
-  libbencodetools = bencodetools; # Added 2022-07-30
-  libbpf_1 = libbpf; # Added 2022-12-06
-  libbson = mongoc; # Added 2024-03-11
+  libayatana-indicator-gtk3 = lib.warn "'libayatana-indicator-gtk3' has been renamed to/replaced by 'libayatana-indicator'" libayatana-indicator; # Converted to warn 2024-11-28
+  libayatana-appindicator-gtk3 = lib.warn "'libayatana-appindicator-gtk3' has been renamed to/replaced by 'libayatana-appindicator'" libayatana-appindicator; # Converted to warn 2024-11-28
+  libbencodetools = lib.warn "'libbencodetools' has been renamed to/replaced by 'bencodetools'" bencodetools; # Converted to warn 2024-11-28
+  libbpf_1 = lib.warn "'libbpf_1' has been renamed to/replaced by 'libbpf'" libbpf; # Converted to warn 2024-11-28
+  libbson = lib.warn "'libbson' has been renamed to/replaced by 'mongoc'" mongoc; # Converted to warn 2024-11-28
   libbitcoin = throw "libbitcoin has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
   libbitcoin-client = throw "libbitcoin-client has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
   libbitcoin-explorer = throw "libbitcoin-explorer has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
   libbitcoin-network = throw "libbitcoin-network has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
   libbitcoin-protocol = throw "libbitcoin-protocol has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
-  libgme = game-music-emu; # Added 2022-07-20
+  libgme = lib.warn "'libgme' has been renamed to/replaced by 'game-music-emu'" game-music-emu; # Converted to warn 2024-11-28
   libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22
   libgpgerror = throw "'libgpgerror' has been renamed to/replaced by 'libgpg-error'"; # Converted to throw 2024-10-17
-  libheimdal = heimdal; # Added 2022-11-18
+  libheimdal = lib.warn "'libheimdal' has been renamed to/replaced by 'heimdal'" heimdal; # Converted to warn 2024-11-28
   libiconv-darwin = darwin.libiconv;
   libixp_hg = libixp;
   libjpeg_drop = throw "'libjpeg_drop' has been renamed to/replaced by 'libjpeg_original'"; # Converted to throw 2024-10-17
   liblastfm = throw "'liblastfm' has been renamed to/replaced by 'libsForQt5.liblastfm'"; # Converted to throw 2024-10-17
   liboop = throw "liboop has been removed as it is unmaintained upstream."; # Added 2024-08-14
   libpqxx_6 = throw "libpqxx_6 has been removed, please use libpqxx"; # Added 2024-10-02
-  libpulseaudio-vanilla = libpulseaudio; # Added 2022-04-20
+  libpulseaudio-vanilla = lib.warn "'libpulseaudio-vanilla' has been renamed to/replaced by 'libpulseaudio'" libpulseaudio; # Converted to warn 2024-11-28
   libquotient = libsForQt5.libquotient; # Added 2023-11-11
   librarian-puppet-go = throw "'librarian-puppet-go' has been removed, as it's upstream is unmaintained"; # Added 2024-06-10
   librdf = throw "'librdf' has been renamed to/replaced by 'lrdf'"; # Converted to throw 2024-10-17
   LibreArp = librearp; # Added 2024-06-12
   LibreArp-lv2 = librearp-lv2; # Added 2024-06-12
   libreddit = throw "'libreddit' has been removed because it is unmaintained upstream. Consider using 'redlib', a maintained fork"; # Added 2024-07-17
-  librtlsdr = rtl-sdr; # Added 2023-02-18
-  librewolf-wayland = librewolf; # Added 2022-11-15
+  librtlsdr = lib.warn "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'" rtl-sdr; # Converted to warn 2024-11-28
+  librewolf-wayland = lib.warn "'librewolf-wayland' has been renamed to/replaced by 'librewolf'" librewolf; # Converted to warn 2024-11-28
   libseat = throw "'libseat' has been renamed to/replaced by 'seatd'"; # Converted to throw 2024-10-17
-  libsForQt515 = libsForQt5; # Added 2022-11-24
+  libsForQt515 = lib.warn "'libsForQt515' has been renamed to/replaced by 'libsForQt5'" libsForQt5; # Converted to warn 2024-11-28
   libstdcxx5 = throw "libstdcxx5 is severly outdated and has been removed"; # Added 2024-11-24
-  libtensorflow-bin = libtensorflow; # Added 2022-09-25
+  libtensorflow-bin = lib.warn "'libtensorflow-bin' has been renamed to/replaced by 'libtensorflow'" libtensorflow; # Converted to warn 2024-11-28
   libtorrentRasterbar = throw "'libtorrentRasterbar' has been renamed to/replaced by 'libtorrent-rasterbar'"; # Converted to throw 2024-10-17
   libtorrentRasterbar-1_2_x = throw "'libtorrentRasterbar-1_2_x' has been renamed to/replaced by 'libtorrent-rasterbar-1_2_x'"; # Converted to throw 2024-10-17
   libtorrentRasterbar-2_0_x = throw "'libtorrentRasterbar-2_0_x' has been renamed to/replaced by 'libtorrent-rasterbar-2_0_x'"; # Converted to throw 2024-10-17
@@ -661,9 +661,9 @@ mapAliases {
   libusb = throw "'libusb' has been renamed to/replaced by 'libusb1'"; # Converted to throw 2024-10-17
   libvpx_1_8 = throw "libvpx_1_8 has been removed because it is impacted by security issues and not used in nixpkgs, move to 'libvpx'"; # Added 2024-07-26
   libwnck3 = libwnck;
-  libyamlcpp = yaml-cpp; # Added 2023-01-29
-  libyamlcpp_0_3 = yaml-cpp_0_3; # Added 2023-01-29
-  lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
+  libyamlcpp = lib.warn "'libyamlcpp' has been renamed to/replaced by 'yaml-cpp'" yaml-cpp; # Converted to warn 2024-11-28
+  libyamlcpp_0_3 = lib.warn "'libyamlcpp_0_3' has been renamed to/replaced by 'yaml-cpp_0_3'" yaml-cpp_0_3; # Converted to warn 2024-11-28
+  lightdm_gtk_greeter = lib.warn "'lightdm_gtk_greeter' has been renamed to/replaced by 'lightdm-gtk-greeter'" lightdm-gtk-greeter; # Converted to warn 2024-11-28
   lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
   limesctl = throw "limesctl has been removed because it is insignificant."; # Added 2024-11-25
   linux_wallpaperengine = throw "linux_wallpaperengine was removed due to freeimage dependency"; # Added 2024-07-19
@@ -673,7 +673,7 @@ mapAliases {
   litecoin = throw "litecoin has been removed as nobody was maintaining it and the packaged version had known vulnerabilities"; # Added 2024-11-24
   litecoind = throw "litecoind has been removed as nobody was maintaining it and the packaged version had known vulnerabilities"; # Added 2024-11-24
   Literate = literate; # Added 2024-06-12
-  llama = walk; # Added 2023-01-23
+  llama = lib.warn "'llama' has been renamed to/replaced by 'walk'" walk; # Converted to warn 2024-11-28
 
   # Linux kernels
   linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
@@ -771,7 +771,7 @@ mapAliases {
   ### M ###
 
   ma1sd = throw "ma1sd was dropped as it is unmaintained"; # Added 2024-07-10
-  MACS2 = macs2; # Added 2023-06-12
+  MACS2 = lib.warn "'MACS2' has been renamed to/replaced by 'macs2'" macs2; # Converted to warn 2024-11-28
   mailctl = throw "mailctl has been renamed to oama"; # Added 2024-08-19
   mailman-rss = throw "The mailman-rss package was dropped since it was unmaintained."; # Added 2024-06-21
   mariadb_110 = throw "mariadb_110 has been removed from nixpkgs, please switch to another version like mariadb_114"; # Added 2024-08-15
@@ -789,19 +789,19 @@ mapAliases {
   matrix-sliding-sync = throw "matrix-sliding-sync has been removed as matrix-synapse 114.0 and later covers its functionality"; # Added 2024-10-20
   maui-nota = libsForQt5.mauiPackages.nota; # added 2022-05-17
   maui-shell = throw "maui-shell has been removed from nixpkgs, it was broken"; # Added 2024-07-15
-  mcomix3 = mcomix; # Added 2022-06-05
+  mcomix3 = lib.warn "'mcomix3' has been renamed to/replaced by 'mcomix'" mcomix; # Converted to warn 2024-11-28
   mdt = md-tui; # Added 2024-09-03
   meme = throw "'meme' has been renamed to/replaced by 'meme-image-generator'"; # Converted to throw 2024-10-17
   mhwaveedit = throw "'mkwaveedit' has been removed due to lack of maintenance upstream. Consider using 'audacity' or 'tenacity' instead";
   microcodeAmd = microcode-amd; # Added 2024-09-08
   microcodeIntel = microcode-intel; # Added 2024-09-08
-  microsoft_gsl = microsoft-gsl; # Added 2023-05-26
+  microsoft_gsl = lib.warn "'microsoft_gsl' has been renamed to/replaced by 'microsoft-gsl'" microsoft-gsl; # Converted to warn 2024-11-28
   MIDIVisualizer = midivisualizer; # Added 2024-06-12
   mikutter = throw "'mikutter' has been removed because the package was broken and had no maintainers"; # Added 2024-10-01
-  mime-types = mailcap; # Added 2022-01-21
+  mime-types = lib.warn "'mime-types' has been renamed to/replaced by 'mailcap'" mailcap; # Converted to warn 2024-11-28
   minetest-touch = minetestclient; # Added 2024-08-12
-  minetestclient_5 = minetestclient; # Added 2023-12-11
-  minetestserver_5 = minetestserver; # Added 2023-12-11
+  minetestclient_5 = lib.warn "'minetestclient_5' has been renamed to/replaced by 'minetestclient'" minetestclient; # Converted to warn 2024-11-28
+  minetestserver_5 = lib.warn "'minetestserver_5' has been renamed to/replaced by 'minetestserver'" minetestserver; # Converted to warn 2024-11-28
   minizip2 = pkgs.minizip-ng; # Added 2022-12-28
   mod_dnssd = throw "'mod_dnssd' has been renamed to/replaced by 'apacheHttpdPackages.mod_dnssd'"; # Converted to throw 2024-10-17
   mod_fastcgi = throw "'mod_fastcgi' has been renamed to/replaced by 'apacheHttpdPackages.mod_fastcgi'"; # Converted to throw 2024-10-17
@@ -818,7 +818,7 @@ mapAliases {
   monero = throw "'monero' has been renamed to/replaced by 'monero-cli'"; # Converted to throw 2024-10-17
   mongodb-4_4 = throw "mongodb-4_4 has been removed, it's end of life since April 2024"; # Added 2024-04-11
   mongodb-5_0 = throw "mongodb-5_0 has been removed, it's end of life since October 2024"; # Added 2024-10-01
-  moz-phab = mozphab; # Added 2022-08-09
+  moz-phab = lib.warn "'moz-phab' has been renamed to/replaced by 'mozphab'" mozphab; # Converted to warn 2024-11-28
   mp3info = throw "'mp3info' has been removed due to lack of maintenance upstream. Consider using 'eartag' or 'tagger' instead"; # Added 2024-09-14
   mpc-cli = mpc; # Added 2024-10-14
   mpc_cli = mpc; # Added 2024-10-14
@@ -828,14 +828,14 @@ mapAliases {
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
   mupdf_1_17 = throw "'mupdf_1_17' has been removed due to being outdated and insecure. Consider using 'mupdf' instead."; # Added 2024-08-22
   mustache-tcl = tclPackages.mustache-tcl; # Added 2024-10-02
-  mutt-with-sidebar = mutt; # Added 2022-09-17
+  mutt-with-sidebar = lib.warn "'mutt-with-sidebar' has been renamed to/replaced by 'mutt'" mutt; # Converted to warn 2024-11-28
   mysql-client = hiPrio mariadb.client;
   mysql = throw "'mysql' has been renamed to/replaced by 'mariadb'"; # Converted to throw 2024-10-17
   mesa_drivers = throw "'mesa_drivers' has been removed, use 'pkgs.mesa' or 'pkgs.mesa.drivers' depending on target use case."; # Converted to throw 2024-07-11
 
   ### N ###
 
-  ncdu_2 = ncdu; # Added 2022-07-22
+  ncdu_2 = lib.warn "'ncdu_2' has been renamed to/replaced by 'ncdu'" ncdu; # Converted to warn 2024-11-28
   neocities-cli = neocities; # Added 2024-07-31
   netbox_3_3 = throw "netbox 3.3 series has been removed as it was EOL"; # Added 2023-09-02
   netbox_3_5 = throw "netbox 3.5 series has been removed as it was EOL"; # Added 2024-01-22
@@ -875,12 +875,12 @@ mapAliases {
 
   nixosTest = testers.nixosTest; # Added 2022-05-05
   nmap-unfree = throw "'nmap-unfree' has been renamed to/replaced by 'nmap'"; # Converted to throw 2024-10-17
-  nodejs-18_x = nodejs_18; # Added 2022-11-06
-  nodejs-slim-18_x = nodejs-slim_18; # Added 2022-11-06
+  nodejs-18_x = lib.warn "'nodejs-18_x' has been renamed to/replaced by 'nodejs_18'" nodejs_18; # Converted to warn 2024-11-28
+  nodejs-slim-18_x = lib.warn "'nodejs-slim-18_x' has been renamed to/replaced by 'nodejs-slim_18'" nodejs-slim_18; # Converted to warn 2024-11-28
   noto-fonts-cjk = throw "'noto-fonts-cjk' has been renamed to/replaced by 'noto-fonts-cjk-sans'"; # Converted to throw 2024-10-17
-  noto-fonts-emoji = noto-fonts-color-emoji; # Added 2023-09-09
-  noto-fonts-extra = noto-fonts; # Added 2023-04-08
-  NSPlist = nsplist; # Added 2024-01-05
+  noto-fonts-emoji = lib.warn "'noto-fonts-emoji' has been renamed to/replaced by 'noto-fonts-color-emoji'" noto-fonts-color-emoji; # Converted to warn 2024-11-28
+  noto-fonts-extra = lib.warn "'noto-fonts-extra' has been renamed to/replaced by 'noto-fonts'" noto-fonts; # Converted to warn 2024-11-28
+  NSPlist = lib.warn "'NSPlist' has been renamed to/replaced by 'nsplist'" nsplist; # Converted to warn 2024-11-28
   nushellFull = lib.warn "`nushellFull` has has been replaced by `nushell` as it's features no longer exist" nushell; # Added 2024-05-30
   nvidia-podman = throw "podman should use the Container Device Interface (CDI) instead. See https://web.archive.org/web/20240729183805/https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html#configuring-podman"; # Added 2024-08-02
   nvidia-thrust = throw "nvidia-thrust has been removed because the project was deprecated; use cudaPackages.cuda_cccl";
@@ -892,22 +892,22 @@ mapAliases {
 
   ### O ###
 
-  o = orbiton; # Added 2023-04-09
-  oathToolkit = oath-toolkit; # Added 2022-04-04
+  o = lib.warn "'o' has been renamed to/replaced by 'orbiton'" orbiton; # Converted to warn 2024-11-28
+  oathToolkit = lib.warn "'oathToolkit' has been renamed to/replaced by 'oath-toolkit'" oath-toolkit; # Converted to warn 2024-11-28
   oauth2_proxy = throw "'oauth2_proxy' has been renamed to/replaced by 'oauth2-proxy'"; # Converted to throw 2024-10-17
   oil = lib.warn "Oil has been replaced with the faster native C++ version and renamed to 'oils-for-unix'. See also https://github.com/oils-for-unix/oils/wiki/Oils-Deployments" oils-for-unix; # Added 2024-10-22
   onevpl-intel-gpu = lib.warn "onevpl-intel-gpu has been renamed to vpl-gpu-rt" vpl-gpu-rt; # Added 2024-06-04
   opencv2 = throw "opencv2 has been removed as it is obsolete and was not used by any other package; please migrate to OpenCV 4"; # Added 2024-08-20
   opencv3 = throw "opencv3 has been removed as it is obsolete and was not used by any other package; please migrate to OpenCV 4"; # Added 2024-08-20
-  openafs_1_8 = openafs; # Added 2022-08-22
+  openafs_1_8 = lib.warn "'openafs_1_8' has been renamed to/replaced by 'openafs'" openafs; # Converted to warn 2024-11-28
   opencl-info = throw "opencl-info has been removed, as the upstream is unmaintained; consider using 'clinfo' instead"; # Added 2024-06-12
   opencomposite-helper = throw "opencomposite-helper has been removed from nixpkgs as it causes issues with some applications. See https://wiki.nixos.org/wiki/VR#OpenComposite for the recommended setup"; # Added 2024-09-07
-  openconnect_gnutls = openconnect; # Added 2022-03-29
+  openconnect_gnutls = lib.warn "'openconnect_gnutls' has been renamed to/replaced by 'openconnect'" openconnect; # Converted to warn 2024-11-28
   opendylan = throw "opendylan has been removed from nixpkgs as it was broken"; # Added 2024-07-15
   opendylan_bin = throw "opendylan_bin has been removed from nixpkgs as it was broken"; # Added 2024-07-15
   openelec-dvb-firmware = throw "'openelec-dvb-firmware' has been renamed to/replaced by 'libreelec-dvb-firmware'"; # Converted to throw 2024-10-17
   openethereum = throw "openethereum development has ceased by upstream. Use alternate clients such as go-ethereum, erigon, or nethermind"; # Added 2024-05-13
-  openimageio2 = openimageio; # Added 2023-01-05
+  openimageio2 = lib.warn "'openimageio2' has been renamed to/replaced by 'openimageio'" openimageio; # Converted to warn 2024-11-28
   openisns = throw "'openisns' has been renamed to/replaced by 'open-isns'"; # Converted to throw 2024-10-17
   openjdk19 = throw "OpenJDK 19 was removed as it has reached its end of life"; # Added 2024-08-01
   openjdk19_headless = throw "OpenJDK 19 was removed as it has reached its end of life"; # Added 2024-08-01
@@ -929,7 +929,7 @@ mapAliases {
   openlens = throw "Lens Closed its source code, package obsolete/stale - consider lens as replacement"; # Added 2024-09-04
   openlp = throw "openlp has been removed for now because the outdated version depended on insecure and removed packages and it needs help to upgrade and maintain it; see https://github.com/NixOS/nixpkgs/pull/314882"; # Added 2024-07-29
   openmpt123 = throw "'openmpt123' has been renamed to/replaced by 'libopenmpt'"; # Converted to throw 2024-10-17
-  openssl_3_0 = openssl_3; # Added 2022-06-27
+  openssl_3_0 = lib.warn "'openssl_3_0' has been renamed to/replaced by 'openssl_3'" openssl_3; # Converted to warn 2024-11-28
   orchis = throw "'orchis' has been renamed to/replaced by 'orchis-theme'"; # Converted to throw 2024-10-17
   onlyoffice-bin = onlyoffice-desktopeditors; # Added 2024-09-20
   onlyoffice-bin_latest = onlyoffice-bin; # Added 2024-07-03
@@ -952,30 +952,30 @@ mapAliases {
 
   ### P ###
 
-  PageEdit = pageedit; # Added 2024-01-21
+  PageEdit = lib.warn "'PageEdit' has been renamed to/replaced by 'pageedit'" pageedit; # Converted to warn 2024-11-28
   p2pvc = throw "p2pvc has been removed as it is unmaintained upstream and depends on OpenCV 2"; # Added 2024-08-20
   packet-cli = throw "'packet-cli' has been renamed to/replaced by 'metal-cli'"; # Converted to throw 2024-10-17
   paperoni = throw "paperoni has been removed, because it is unmaintained"; # Added 2024-07-14
   paperless = throw "'paperless' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2024-10-17
-  paperless-ng = paperless-ngx; # Added 2022-04-11
+  paperless-ng = lib.warn "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'" paperless-ngx; # Converted to warn 2024-11-28
   partition-manager = libsForQt5.partitionmanager; # Added 2024-01-08
-  patchelfStable = patchelf; # Added 2024-01-25
+  patchelfStable = lib.warn "'patchelfStable' has been renamed to/replaced by 'patchelf'" patchelf; # Converted to warn 2024-11-28
   paup =  paup-cli; # Added 2024-09-11
-  pcsctools = pcsc-tools; # Added 2023-12-07
+  pcsctools = lib.warn "'pcsctools' has been renamed to/replaced by 'pcsc-tools'" pcsc-tools; # Converted to warn 2024-11-28
   pcsxr = throw "pcsxr was removed as it has been abandoned for over a decade; please use DuckStation, Mednafen, or the RetroArch PCSX ReARMed core"; # Added 2024-08-20
   pdf4tcl = tclPackages.pdf4tcl; # Added 2024-10-02
-  peach = asouldocs; # Added 2022-08-28
+  peach = lib.warn "'peach' has been renamed to/replaced by 'asouldocs'" asouldocs; # Converted to warn 2024-11-28
   percona-server_innovation = lib.warn "Percona upstream has decided to skip all Innovation releases of MySQL and only release LTS versions." percona-server; # Added 2024-10-13
   percona-server_lts = percona-server; # Added 2024-10-13
   percona-xtrabackup_innovation = lib.warn "Percona upstream has decided to skip all Innovation releases of MySQL and only release LTS versions." percona-xtrabackup; # Added 2024-10-13
   percona-xtrabackup_lts = percona-xtrabackup; # Added 2024-10-13
-  pentablet-driver = xp-pen-g430-driver; # Added 2022-06-23
+  pentablet-driver = lib.warn "'pentablet-driver' has been renamed to/replaced by 'xp-pen-g430-driver'" xp-pen-g430-driver; # Converted to warn 2024-11-28
   perldevel = throw "'perldevel' has been dropped due to lack of updates in nixpkgs and lack of consistent support for devel versions by 'perl-cross' releases, use 'perl' instead";
   perldevelPackages = perldevel;
   petrinizer = throw "'petrinizer' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   pgadmin = pgadmin4;
-  pharo-spur64 = pharo; # Added 2022-08-03
-  picom-next = picom; # Added 2024-02-13
+  pharo-spur64 = lib.warn "'pharo-spur64' has been renamed to/replaced by 'pharo'" pharo; # Converted to warn 2024-11-28
+  picom-next = lib.warn "'picom-next' has been renamed to/replaced by 'picom'" picom; # Converted to warn 2024-11-28
   pict-rs_0_3 = throw "pict-rs_0_3 has been removed, as it was an outdated version and no longer compiled"; # Added 2024-08-20
 
   pipewire_0_2 = throw "pipewire_0_2 has been removed as it is outdated and no longer used"; # Added 2024-07-28
@@ -984,7 +984,7 @@ mapAliases {
   pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
   pltScheme = racket; # just to be sure
   poretools = throw "poretools has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-03
-  powerdns = pdns; # Added 2022-03-28
+  powerdns = lib.warn "'powerdns' has been renamed to/replaced by 'pdns'" pdns; # Converted to warn 2024-11-28
 
   # postgresql plugins
   cstore_fdw = postgresqlPackages.cstore_fdw;
@@ -1023,13 +1023,13 @@ mapAliases {
   pivx = throw "pivx has been removed as it was marked as broken"; # Added 2024-07-15
   pivxd = throw "pivxd has been removed as it was marked as broken"; # Added 2024-07-15
 
-  PlistCpp = plistcpp; # Added 2024-01-05
-  pocket-updater-utility = pupdate; # Added 2024-01-25
+  PlistCpp = lib.warn "'PlistCpp' has been renamed to/replaced by 'plistcpp'" plistcpp; # Converted to warn 2024-11-28
+  pocket-updater-utility = lib.warn "'pocket-updater-utility' has been renamed to/replaced by 'pupdate'" pupdate; # Converted to warn 2024-11-28
   prismlauncher-qt5 = throw "'prismlauncher-qt5' has been removed from nixpkgs. Please use 'prismlauncher'"; # Added 2024-04-20
   prismlauncher-qt5-unwrapped = throw "'prismlauncher-qt5-unwrapped' has been removed from nixpkgs. Please use 'prismlauncher-unwrapped'"; # Added 2024-04-20
   probe-rs = probe-rs-tools; # Added 2024-05-23
   probe-run = throw "probe-run is deprecated upstream.  Use probe-rs instead."; # Added 2024-05-23
-  prometheus-dmarc-exporter = dmarc-metrics-exporter; # added 2022-05-31
+  prometheus-dmarc-exporter = lib.warn "'prometheus-dmarc-exporter' has been renamed to/replaced by 'dmarc-metrics-exporter'" dmarc-metrics-exporter; # Converted to warn 2024-11-28
   prometheus-dovecot-exporter = dovecot_exporter; # Added 2024-06-10
   prometheus-openldap-exporter = throw "'prometheus-openldap-exporter' has been removed from nixpkgs, as it was unmaintained"; # Added 2024-09-01
   prometheus-minio-exporter = throw "'prometheus-minio-exporter' has been removed from nixpkgs, use Minio's built-in Prometheus integration instead"; # Added 2024-06-10
@@ -1037,31 +1037,31 @@ mapAliases {
   protobuf3_24 = protobuf_24;
   protobuf3_23 = protobuf_23;
   protobuf3_21 = protobuf_21;
-  protonup = protonup-ng; # Added 2022-11-06
+  protonup = lib.warn "'protonup' has been renamed to/replaced by 'protonup-ng'" protonup-ng; # Converted to warn 2024-11-28
   protonvpn-gui_legacy = throw "protonvpn-gui_legacy source code was removed from upstream. Use protonvpn-gui instead."; # Added 2024-10-12
-  proxmark3-rrg = proxmark3; # Added 2023-07-25
+  proxmark3-rrg = lib.warn "'proxmark3-rrg' has been renamed to/replaced by 'proxmark3'" proxmark3; # Converted to warn 2024-11-28
   psensor = throw "'psensor' has been removed due to lack of maintenance upstream. Consider using 'mission-center', 'resources' or 'monitorets' instead"; # Added 2024-09-14
   pyo3-pack = maturin;
   pypi2nix = throw "pypi2nix has been removed due to being unmaintained";
-  pypolicyd-spf = spf-engine; # Added 2022-10-09
-  python = python2; # Added 2022-01-11
+  pypolicyd-spf = lib.warn "'pypolicyd-spf' has been renamed to/replaced by 'spf-engine'" spf-engine; # Converted to warn 2024-11-28
+  python = lib.warn "'python' has been renamed to/replaced by 'python2'" python2; # Converted to warn 2024-11-28
   python-swiftclient = throw "'python-swiftclient' has been renamed to/replaced by 'swiftclient'"; # Converted to throw 2024-10-17
-  pythonFull = python2Full; # Added 2022-01-11
+  pythonFull = lib.warn "'pythonFull' has been renamed to/replaced by 'python2Full'" python2Full; # Converted to warn 2024-11-28
   pythonPackages = python.pkgs; # Added 2022-01-11
 
   ### Q ###
 
   qbittorrent-qt5 = throw "'qbittorrent-qt5' has been removed as qBittorrent 5 dropped support for Qt 5. Please use 'qbittorrent'"; # Added 2024-09-30
   qcsxcad = throw "'qcsxcad' has been renamed to/replaced by 'libsForQt5.qcsxcad'"; # Converted to throw 2024-10-17
-  qflipper = qFlipper; # Added 2022-02-11
+  qflipper = lib.warn "'qflipper' has been renamed to/replaced by 'qFlipper'" qFlipper; # Converted to warn 2024-11-28
   qscintilla = libsForQt5.qscintilla; # Added 2023-09-20
   qscintilla-qt6 = qt6Packages.qscintilla; # Added 2023-09-20
-  qt515 = qt5; # Added 2022-11-24
+  qt515 = lib.warn "'qt515' has been renamed to/replaced by 'qt5'" qt5; # Converted to warn 2024-11-28
   qt5ct = throw "'qt5ct' has been renamed to/replaced by 'libsForQt5.qt5ct'"; # Converted to throw 2024-10-17
   qt6ct = qt6Packages.qt6ct; # Added 2023-03-07
   qtcurve = throw "'qtcurve' has been renamed to/replaced by 'libsForQt5.qtcurve'"; # Converted to throw 2024-10-17
   qtile-unwrapped = python3.pkgs.qtile; # Added 2023-05-12
-  quantum-espresso-mpi = quantum-espresso; # Added 2023-11-23
+  quantum-espresso-mpi = lib.warn "'quantum-espresso-mpi' has been renamed to/replaced by 'quantum-espresso'" quantum-espresso; # Converted to warn 2024-11-28
   quicklispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesABCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesCCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
@@ -1078,11 +1078,11 @@ mapAliases {
   radare2-cutter = throw "'radare2-cutter' has been renamed to/replaced by 'cutter'"; # Converted to throw 2024-10-17
   radicle-cli = throw "'radicle-cli' was removed in favor of 'radicle-node'"; # Added 2024-05-04
   radicle-upstream = throw "'radicle-upstream' was sunset, see <https://community.radworks.org/t/2962>"; # Added 2024-05-04
-  railway-travel = diebahn; # Added 2024-04-01
-  rambox-pro = rambox; # Added 2022-12-12
+  railway-travel = lib.warn "'railway-travel' has been renamed to/replaced by 'diebahn'" diebahn; # Converted to warn 2024-11-28
+  rambox-pro = lib.warn "'rambox-pro' has been renamed to/replaced by 'rambox'" rambox; # Converted to warn 2024-11-28
   rapidjson-unstable = lib.warn "'rapidjson-unstable' has been renamed to 'rapidjson'" rapidjson; # Added 2024-07-28
-  redocly-cli = redocly; # Added 2024-04-14
-  redpanda = redpanda-client; # Added 2023-10-14
+  redocly-cli = lib.warn "'redocly-cli' has been renamed to/replaced by 'redocly'" redocly; # Converted to warn 2024-11-28
+  redpanda = lib.warn "'redpanda' has been renamed to/replaced by 'redpanda-client'" redpanda-client; # Converted to warn 2024-11-28
   redpanda-server = throw "'redpanda-server' has been removed because it was broken for a long time"; # Added 2024-06-10
   relibc = throw "relibc has been removed due to lack of maintenance"; # Added 2024-09-02
   replay-sorcery = throw "replay-sorcery has been removed as it is unmaintained upstream. Consider using gpu-screen-recorder or obs-studio instead."; # Added 2024-07-13
@@ -1090,17 +1090,17 @@ mapAliases {
   retroarchBare = retroarch-bare; # Added 2024-11-23
   retroarchFull = retroarch-full; # Added 2024-11-23
   retroshare06 = retroshare;
-  rigsofrods = rigsofrods-bin; # Added 2023-03-22
+  rigsofrods = lib.warn "'rigsofrods' has been renamed to/replaced by 'rigsofrods-bin'" rigsofrods-bin; # Converted to warn 2024-11-28
   ring-daemon = throw "'ring-daemon' has been renamed to/replaced by 'jami-daemon'"; # Converted to throw 2024-10-17
   rippled = throw "rippled has been removed as it was broken and had not been updated since 2022"; # Added 2024-11-25
   rippled-validator-keys-tool = throw "rippled-validator-keys-tool has been removed as it was broken and had not been updated since 2022"; # Added 2024-11-25
-  rockbox_utility = rockbox-utility; # Added 2022-03-17
+  rockbox_utility = lib.warn "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'" rockbox-utility; # Converted to warn 2024-11-28
   rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
-  rr-unstable = rr; # Added 2022-09-17
-  rtx = mise; # Added 2024-01-05
+  rr-unstable = lib.warn "'rr-unstable' has been renamed to/replaced by 'rr'" rr; # Converted to warn 2024-11-28
+  rtx = lib.warn "'rtx' has been renamed to/replaced by 'mise'" mise; # Converted to warn 2024-11-28
   runCommandNoCC = runCommand;
   runCommandNoCCLocal = runCommandLocal;
-  rustc-wasm32 = rustc; # Added 2023-12-01
+  rustc-wasm32 = lib.warn "'rustc-wasm32' has been renamed to/replaced by 'rustc'" rustc; # Converted to warn 2024-11-28
   rustic-rs = rustic; # Added 2024-08-02
   rxvt_unicode = throw "'rxvt_unicode' has been renamed to/replaced by 'rxvt-unicode-unwrapped'"; # Converted to throw 2024-10-17
   rxvt_unicode-with-plugins = throw "'rxvt_unicode-with-plugins' has been renamed to/replaced by 'rxvt-unicode'"; # Converted to throw 2024-10-17
@@ -1116,7 +1116,7 @@ mapAliases {
   s2n = throw "'s2n' has been renamed to/replaced by 's2n-tls'"; # Converted to throw 2024-10-17
   sandboxfs = throw "'sandboxfs' has been removed due to being unmaintained, consider using linux namespaces for sandboxing instead"; # Added 2024-06-06
   sane-backends-git = throw "'sane-backends-git' has been renamed to/replaced by 'sane-backends'"; # Converted to throw 2024-10-17
-  scantailor = scantailor-advanced; # Added 2022-05-26
+  scantailor = lib.warn "'scantailor' has been renamed to/replaced by 'scantailor-advanced'" scantailor-advanced; # Converted to warn 2024-11-28
   schildichat-web = throw ''
     schildichat has been removed as it is severely lacking behind the Element upstream and does not receive regular security fixes.
     Please participate in upstream discussion on getting out new releases:
@@ -1124,15 +1124,15 @@ mapAliases {
     https://github.com/SchildiChat/schildichat-desktop/issues/215''; # Added 2023-12-05
   schildichat-desktop = schildichat-web;
   schildichat-desktop-wayland = schildichat-web;
-  scitoken-cpp = scitokens-cpp; # Added 2024-02-12
+  scitoken-cpp = lib.warn "'scitoken-cpp' has been renamed to/replaced by 'scitokens-cpp'" scitokens-cpp; # Converted to warn 2024-11-28
   semeru-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   semeru-jre-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   sensu = throw "sensu has been removed as the upstream project is deprecated. Consider using `sensu-go`"; # Added 2024-10-28
   session-desktop-appimage = session-desktop;
-  sequoia = sequoia-sq; # Added 2023-06-26
-  sexp = sexpp; # Added 2023-07-03
+  sequoia = lib.warn "'sequoia' has been renamed to/replaced by 'sequoia-sq'" sequoia-sq; # Converted to warn 2024-11-28
+  sexp = lib.warn "'sexp' has been renamed to/replaced by 'sexpp'" sexpp; # Converted to warn 2024-11-28
   inherit (libsForQt5.mauiPackages) shelf; # added 2022-05-17
-  shipyard = jumppad; # Added 2023-06-06
+  shipyard = lib.warn "'shipyard' has been renamed to/replaced by 'jumppad'" jumppad; # Converted to warn 2024-11-28
   signal-desktop-beta = throw "signal-desktop-beta has been removed to make the signal-desktop package easier to maintain";
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
@@ -1140,11 +1140,11 @@ mapAliases {
   slack-dark = throw "'slack-dark' has been renamed to/replaced by 'slack'"; # Converted to throw 2024-10-17
   slurm-llnl = slurm; # renamed July 2017
   snapTools = throw "snapTools was removed because makeSnap produced broken snaps and it was the only function in snapTools. See https://github.com/NixOS/nixpkgs/issues/100618 for more details."; # 2024-03-04;
-  soldat-unstable = opensoldat; # Added 2022-07-02
-  soundOfSorting = sound-of-sorting; # Added 2023-07-07
+  soldat-unstable = lib.warn "'soldat-unstable' has been renamed to/replaced by 'opensoldat'" opensoldat; # Converted to warn 2024-11-28
+  soundOfSorting = lib.warn "'soundOfSorting' has been renamed to/replaced by 'sound-of-sorting'" sound-of-sorting; # Converted to warn 2024-11-28
   SP800-90B_EntropyAssessment = sp800-90b-entropyassessment; # Added on 2024-06-12
   SPAdes = spades; # Added 2024-06-12
-  spark2014 = gnatprove; # Added 2024-02-25
+  spark2014 = lib.warn "'spark2014' has been renamed to/replaced by 'gnatprove'" gnatprove; # Converted to warn 2024-11-28
 
   # Added 2020-02-10
   sourceHanSansPackages = {
@@ -1173,11 +1173,11 @@ mapAliases {
   # spidermonkey is not ABI upwards-compatible, so only allow this for nix-shell
   spidermonkey = throw "'spidermonkey' has been renamed to/replaced by 'spidermonkey_78'"; # Converted to throw 2024-10-17
   spidermonkey_102 = throw "'spidermonkey_102' is EOL since 2023/03"; # Added 2024-08-07
-  spotify-unwrapped = spotify; # added 2022-11-06
+  spotify-unwrapped = lib.warn "'spotify-unwrapped' has been renamed to/replaced by 'spotify'" spotify; # Converted to warn 2024-11-28
   spring-boot = throw "'spring-boot' has been renamed to/replaced by 'spring-boot-cli'"; # Converted to throw 2024-10-17
   sqldeveloper = throw "sqldeveloper was dropped due to being severely out-of-date and having a dependency on JavaFX for Java 8, which we do not support"; # Added 2024-11-02
   srvc = throw "'srvc' has been removed, as it was broken and unmaintained"; # Added 2024-09-09
-  ssm-agent = amazon-ssm-agent; # Added 2023-10-17
+  ssm-agent = lib.warn "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'" amazon-ssm-agent; # Converted to warn 2024-11-28
   starpls-bin = starpls;
   starspace = throw "starspace has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
   steamPackages = {
@@ -1191,9 +1191,9 @@ mapAliases {
     steamcmd = lib.warn "`steamPackages.steamcmd` has been moved to top level as `steamcmd`" steamcmd;
   };
   steam-small = steam; # Added 2024-09-12
-  steam-run-native = steam-run; # added 2022-02-21
-  StormLib = stormlib; # Added 2024-01-21
-  sumneko-lua-language-server = lua-language-server; # Added 2023-02-07
+  steam-run-native = lib.warn "'steam-run-native' has been renamed to/replaced by 'steam-run'" steam-run; # Converted to warn 2024-11-28
+  StormLib = lib.warn "'StormLib' has been renamed to/replaced by 'stormlib'" stormlib; # Converted to warn 2024-11-28
+  sumneko-lua-language-server = lib.warn "'sumneko-lua-language-server' has been renamed to/replaced by 'lua-language-server'" lua-language-server; # Converted to warn 2024-11-28
   sumokoin = throw "sumokoin has been removed as it was abandoned upstream"; # Added 2024-11-23
   swiProlog = lib.warn "swiProlog has been renamed to swi-prolog" swi-prolog; # Added 2024-09-07
   swiPrologWithGui = lib.warn "swiPrologWithGui has been renamed to swi-prolog-gui" swi-prolog-gui; # Added 2024-09-07
@@ -1206,7 +1206,7 @@ mapAliases {
   symbiyosys = sby; # Added 2024-08-18
   sync = taler-sync; # Added 2024-09-04
   syncthing-cli = throw "'syncthing-cli' has been renamed to/replaced by 'syncthing'"; # Converted to throw 2024-10-17
-  syncthingtray-qt6 = syncthingtray; # Added 2024-03-06
+  syncthingtray-qt6 = lib.warn "'syncthingtray-qt6' has been renamed to/replaced by 'syncthingtray'" syncthingtray; # Converted to warn 2024-11-28
 
   ### T ###
 
@@ -1214,9 +1214,9 @@ mapAliases {
   tailor = throw "'tailor' has been removed from nixpkgs, as it was unmaintained upstream."; # Added 2024-11-02
   tangogps = throw "'tangogps' has been renamed to/replaced by 'foxtrotgps'"; # Converted to throw 2024-10-17
   taskwarrior = lib.warn "taskwarrior was replaced by taskwarrior3, which requires manual transition from taskwarrior 2.6, read upstream's docs: https://taskwarrior.org/docs/upgrade-3/" taskwarrior2;
-  taplo-cli = taplo; # Added 2022-07-30
-  taplo-lsp = taplo; # Added 2022-07-30
-  taro = taproot-assets; # Added 2023-07-04
+  taplo-cli = lib.warn "'taplo-cli' has been renamed to/replaced by 'taplo'" taplo; # Converted to warn 2024-11-28
+  taplo-lsp = lib.warn "'taplo-lsp' has been renamed to/replaced by 'taplo'" taplo; # Converted to warn 2024-11-28
+  taro = lib.warn "'taro' has been renamed to/replaced by 'taproot-assets'" taproot-assets; # Converted to warn 2024-11-28
   tcl-fcgi = tclPackages.tcl-fcgi; # Added 2024-10-02
   tclcurl = tclPackages.tclcurl; # Added 2024-10-02
   tcllib = tclPackages.tcllib; # Added 2024-10-02
@@ -1225,7 +1225,7 @@ mapAliases {
   tcludp = tclPackages.tcludp; # Added 2024-10-02
   tclvfs = tclPackages.tclvfs; # Added 2024-10-02
   tclx = tclPackages.tclx; # Added 2024-10-02
-  tdesktop = telegram-desktop; # Added 2023-04-07
+  tdesktop = lib.warn "'tdesktop' has been renamed to/replaced by 'telegram-desktop'" telegram-desktop; # Converted to warn 2024-11-28
   tdom = tclPackages.tdom; # Added 2024-10-02
   teamspeak_client = teamspeak3; # Added 2024-11-07
   teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
@@ -1241,20 +1241,20 @@ mapAliases {
   temurin-bin-16 = throw "Temurin 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   temurin-jre-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
   temurin-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
-  tepl = libgedit-tepl; # Added 2024-04-29
+  tepl = lib.warn "'tepl' has been renamed to/replaced by 'libgedit-tepl'" libgedit-tepl; # Converted to warn 2024-11-28
   testVersion = testers.testVersion; # Added 2022-04-20
-  tfplugindocs = terraform-plugin-docs; # Added 2023-11-01
+  tfplugindocs = lib.warn "'tfplugindocs' has been renamed to/replaced by 'terraform-plugin-docs'" terraform-plugin-docs; # Converted to warn 2024-11-28
   invalidateFetcherByDrvHash = testers.invalidateFetcherByDrvHash; # Added 2022-05-05
   timescale-prometheus = throw "'timescale-prometheus' has been renamed to/replaced by 'promscale'"; # Converted to throw 2024-10-17
   tightvnc = throw "'tightvnc' has been removed as the version 1.3 is not maintained upstream anymore and is insecure"; # Added 2024-08-22
   tix = tclPackages.tix; # Added 2024-10-02
-  tkcvs = tkrev; # Added 2022-03-07
+  tkcvs = lib.warn "'tkcvs' has been renamed to/replaced by 'tkrev'" tkrev; # Converted to warn 2024-11-28
   tkimg = tclPackages.tkimg; # Added 2024-10-02
   toil = throw "toil was removed as it was broken and requires obsolete versions of libraries"; # Added 2024-09-22
   tokodon = plasma5Packages.tokodon;
-  tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
+  tokyo-night-gtk = lib.warn "'tokyo-night-gtk' has been renamed to/replaced by 'tokyonight-gtk-theme'" tokyonight-gtk-theme; # Converted to warn 2024-11-28
   tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
-  tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
+  tor-browser-bundle-bin = lib.warn "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'" tor-browser; # Converted to warn 2024-11-28
   torq = throw "torq has been removed because the project went closed source"; # Added 2024-11-24
   transmission = lib.warn (transmission3Warning {}) transmission_3; # Added 2024-06-10
   transmission-gtk = lib.warn (transmission3Warning {suffix = "-gtk";}) transmission_3-gtk; # Added 2024-06-10
@@ -1263,30 +1263,30 @@ mapAliases {
   libtransmission = lib.warn (transmission3Warning {prefix = "lib";}) libtransmission_3; # Added 2024-06-10
   tracker = lib.warn "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-30
   tracker-miners = lib.warn "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-30
-  transfig = fig2dev; # Added 2022-02-15
-  transifex-client = transifex-cli; # Added 2023-12-29
+  transfig = lib.warn "'transfig' has been renamed to/replaced by 'fig2dev'" fig2dev; # Converted to warn 2024-11-28
+  transifex-client = lib.warn "'transifex-client' has been renamed to/replaced by 'transifex-cli'" transifex-cli; # Converted to warn 2024-11-28
   trfl = throw "trfl has been removed, because it has not received an update for 3 years and was broken"; # Added 2024-07-25
-  trezor_agent = trezor-agent; # Added 2024-01-07
+  trezor_agent = lib.warn "'trezor_agent' has been renamed to/replaced by 'trezor-agent'" trezor-agent; # Converted to warn 2024-11-28
   openai-triton-llvm = triton-llvm; # added 2024-07-18
   trust-dns = hickory-dns; # Added 2024-08-07
   tumpa = throw "tumpa has been removed, as it is broken"; # Added 2024-07-15
   turbogit = throw "turbogit has been removed as it is unmaintained upstream and depends on an insecure version of libgit2"; # Added 2024-08-25
-  tvbrowser-bin = tvbrowser; # Added 2023-03-02
+  tvbrowser-bin = lib.warn "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'" tvbrowser; # Converted to warn 2024-11-28
   tvheadend = throw "tvheadend has been removed as it nobody was willing to maintain it and it was stuck on an unmaintained version that required FFmpeg 4; please see https://github.com/NixOS/nixpkgs/pull/332259 if you are interested in maintaining a newer version"; # Added 2024-08-21
-  typst-fmt = typstfmt; # Added 2023-07-15
+  typst-fmt = lib.warn "'typst-fmt' has been renamed to/replaced by 'typstfmt'" typstfmt; # Converted to warn 2024-11-28
   typst-preview = throw "The features of 'typst-preview' have been consolidated to 'tinymist', an all-in-one language server for typst"; # Added 2024-07-07
 
   ### U ###
 
-  uade123 = uade; # Added 2022-07-30
+  uade123 = lib.warn "'uade123' has been renamed to/replaced by 'uade'" uade; # Converted to warn 2024-11-28
   uberwriter = throw "'uberwriter' has been renamed to/replaced by 'apostrophe'"; # Converted to throw 2024-10-17
   ubootBeagleboneBlack = throw "'ubootBeagleboneBlack' has been renamed to/replaced by 'ubootAmx335xEVM'"; # Converted to throw 2024-10-17
-  ubuntu_font_family = ubuntu-classic; # Added 2024-02-19
-  uclibc = uclibc-ng; # Added 2022-06-16
-  uclibcCross = uclibc-ng; # Added 2022-06-16
+  ubuntu_font_family = lib.warn "'ubuntu_font_family' has been renamed to/replaced by 'ubuntu-classic'" ubuntu-classic; # Converted to warn 2024-11-28
+  uclibc = lib.warn "'uclibc' has been renamed to/replaced by 'uclibc-ng'" uclibc-ng; # Converted to warn 2024-11-28
+  uclibcCross = lib.warn "'uclibcCross' has been renamed to/replaced by 'uclibc-ng'" uclibc-ng; # Converted to warn 2024-11-28
   unicorn-emu = throw "'unicorn-emu' has been renamed to/replaced by 'unicorn'"; # Converted to throw 2024-10-17
   uniffi-bindgen = throw "uniffi-bindgen has been removed since upstream no longer provides a standalone package for the CLI";
-  unifi-poller = unpoller; # Added 2022-11-24
+  unifi-poller = lib.warn "'unifi-poller' has been renamed to/replaced by 'unpoller'" unpoller; # Converted to warn 2024-11-28
   unifi-video = throw "unifi-video has been removed as it has been unsupported upstream since 2021"; # Added 2024-10-01
   unifi5 = throw "'unifi5' has been removed since its required MongoDB version is EOL."; # Added 2024-04-11
   unifi6 = throw "'unifi6' has been removed since its required MongoDB version is EOL."; # Added 2024-04-11
@@ -1305,30 +1305,30 @@ mapAliases {
   urxvt_vtwheel = throw "'urxvt_vtwheel' has been renamed to/replaced by 'rxvt-unicode-plugins.vtwheel'"; # Converted to throw 2024-10-17
   ut2004Packages = throw "UT2004 requires libstdc++5 which is not supported by nixpkgs anymore"; # Added 2024-11-24
   ut2004demo = ut2004Packages; # Added 2024-11-24
-  util-linuxCurses = util-linux; # Added 2022-04-12
+  util-linuxCurses = lib.warn "'util-linuxCurses' has been renamed to/replaced by 'util-linux'" util-linux; # Converted to warn 2024-11-28
   utillinux = util-linux; # Added 2020-11-24, keep until node2nix is phased out, see https://github.com/NixOS/nixpkgs/issues/229475
 
   ### V ###
 
   validphys2 = throw "validphys2 has been removed, since it has a broken dependency that was removed"; # Added 2024-08-21
   vamp = { vampSDK = vamp-plugin-sdk; }; # Added 2020-03-26
-  vaapiIntel = intel-vaapi-driver; # Added 2023-05-31
+  vaapiIntel = lib.warn "'vaapiIntel' has been renamed to/replaced by 'intel-vaapi-driver'" intel-vaapi-driver; # Converted to warn 2024-11-28
   vaapiVdpau = libva-vdpau-driver; # Added 2024-06-05
   vaultwarden-vault = vaultwarden.webvault; # Added 2022-12-13
   varnish74 = throw "varnish 7.4 is EOL. Either use the LTS or upgrade."; # Added 2024-10-31
   varnish74Packages = throw "varnish 7.4 is EOL. Either use the LTS or upgrade."; # Added 2024-10-31
   vdirsyncerStable = vdirsyncer; # Added 2020-11-08, see https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168
-  ventoy-bin = ventoy; # Added 2023-04-12
-  ventoy-bin-full = ventoy-full; # Added 2023-04-12
+  ventoy-bin = lib.warn "'ventoy-bin' has been renamed to/replaced by 'ventoy'" ventoy; # Converted to warn 2024-11-28
+  ventoy-bin-full = lib.warn "'ventoy-bin-full' has been renamed to/replaced by 'ventoy-full'" ventoy-full; # Converted to warn 2024-11-28
   verilog = iverilog; # Added 2024-07-12
-  ViennaRNA = viennarna; # Added 2023-08-23
-  vimHugeX = vim-full; # Added 2022-12-04
-  vim_configurable = vim-full; # Added 2022-12-04
+  ViennaRNA = lib.warn "'ViennaRNA' has been renamed to/replaced by 'viennarna'" viennarna; # Converted to warn 2024-11-28
+  vimHugeX = lib.warn "'vimHugeX' has been renamed to/replaced by 'vim-full'" vim-full; # Converted to warn 2024-11-28
+  vim_configurable = lib.warn "'vim_configurable' has been renamed to/replaced by 'vim-full'" vim-full; # Converted to warn 2024-11-28
   vinagre = throw "'vinagre' has been removed as it has been archived upstream. Consider using 'gnome-connections' or 'remmina' instead"; # Added 2024-09-14
   vinegar = throw "'vinegar' was removed due to being blocked by Roblox, rendering the package useless"; # Added 2024-08-23
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
-  vkBasalt = vkbasalt; # Added 2022-11-22
-  vkdt-wayland = vkdt; # Added 2024-04-19
+  vkBasalt = lib.warn "'vkBasalt' has been renamed to/replaced by 'vkbasalt'" vkbasalt; # Converted to warn 2024-11-28
+  vkdt-wayland = lib.warn "'vkdt-wayland' has been renamed to/replaced by 'vkdt'" vkdt; # Converted to warn 2024-11-28
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
   inherit (libsForQt5.mauiPackages) vvave; # added 2022-05-17
 
@@ -1345,7 +1345,7 @@ mapAliases {
   waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
   webkitgtk = lib.warn "Explicitly set the ABI version of 'webkitgtk'" webkitgtk_4_0;
   wineWayland = wine-wayland;
-  win-virtio = virtio-win; # Added 2023-10-17
+  win-virtio = lib.warn "'win-virtio' has been renamed to/replaced by 'virtio-win'" virtio-win; # Converted to warn 2024-11-28
   wkhtmltopdf-bin = wkhtmltopdf; # Added 2024-07-17
   wlroots_0_16 = throw "'wlroots_0_16' has been removed in favor of newer versions"; # Added 2024-07-14
   wlroots = wlroots_0_18; # wlroots is unstable, we must keep depending on 'wlroots_0_*', convert to package after a stable(1.x) release
@@ -1358,7 +1358,7 @@ mapAliases {
   wpa_supplicant_ro_ssids = lib.trivial.warn "Deprecated package: Please use wpa_supplicant instead. Read-only SSID patches are now upstream!" wpa_supplicant;
   wrapLisp_old = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   wmii_hg = wmii;
-  wrapGAppsHook = wrapGAppsHook3; # Added 2024-03-26
+  wrapGAppsHook = lib.warn "'wrapGAppsHook' has been renamed to/replaced by 'wrapGAppsHook3'" wrapGAppsHook3; # Converted to warn 2024-11-28
   write_stylus = styluslabs-write-bin; # Added 2024-10-09
 
   ### X ###
@@ -1382,22 +1382,22 @@ mapAliases {
   xmake-core-sv = throw "'xmake-core-sv' has been removed, use 'libsv' instead"; # Added 2024-10-10
   xonsh-unwrapped = python3Packages.xonsh; # Added 2024-06-18
   xprite-editor = throw "'xprite-editor' has been removed due to lack of maintenance upstream. Consider using 'pablodraw' or 'aseprite' instead"; # Added 2024-09-14
-  xulrunner = firefox-unwrapped; # Added 2023-11-03
+  xulrunner = lib.warn "'xulrunner' has been renamed to/replaced by 'firefox-unwrapped'" firefox-unwrapped; # Converted to warn 2024-11-28
   xvfb_run = throw "'xvfb_run' has been renamed to/replaced by 'xvfb-run'"; # Converted to throw 2024-10-17
   xwaylandvideobridge = libsForQt5.xwaylandvideobridge; # Added 2024-09-27
 
   ### Y ###
 
   yacc = throw "'yacc' has been renamed to/replaced by 'bison'"; # Converted to throw 2024-10-17
-  yafaray-core = libyafaray; # Added 2022-09-23
+  yafaray-core = lib.warn "'yafaray-core' has been renamed to/replaced by 'libyafaray'" libyafaray; # Converted to warn 2024-11-28
   youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
   yrd = throw "'yrd' has been removed, as it was broken and unmaintained"; # added 2024-05-27
 
   ### Z ###
 
-  zfsStable = zfs; # Added 2024-02-26
-  zfsUnstable = zfs_unstable; # Added 2024-02-26
-  zinc = zincsearch; # Added 2023-05-28
+  zfsStable = lib.warn "'zfsStable' has been renamed to/replaced by 'zfs'" zfs; # Converted to warn 2024-11-28
+  zfsUnstable = lib.warn "'zfsUnstable' has been renamed to/replaced by 'zfs_unstable'" zfs_unstable; # Converted to warn 2024-11-28
+  zinc = lib.warn "'zinc' has been renamed to/replaced by 'zincsearch'" zincsearch; # Converted to warn 2024-11-28
   zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
   zkg = throw "'zkg' has been replaced by 'zeek'";
   zq = zed.overrideAttrs (old: { meta = old.meta // { mainProgram = "zq"; }; }); # Added 2023-02-06
@@ -1407,12 +1407,12 @@ mapAliases {
 
 
   dina-font-pcf = throw "'dina-font-pcf' has been renamed to/replaced by 'dina-font'"; # Converted to throw 2024-10-17
-  dnscrypt-proxy2 = dnscrypt-proxy; # Added 2023-02-02
+  dnscrypt-proxy2 = lib.warn "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'" dnscrypt-proxy; # Converted to warn 2024-11-28
 
   posix_man_pages = throw "'posix_man_pages' has been renamed to/replaced by 'man-pages-posix'"; # Converted to throw 2024-10-17
   ttyrec = throw "'ttyrec' has been renamed to/replaced by 'ovh-ttyrec'"; # Converted to throw 2024-10-17
   zplugin = throw "'zplugin' has been renamed to/replaced by 'zinit'"; # Converted to throw 2024-10-17
-  zyn-fusion = zynaddsubfx; # Added 2022-08-05
+  zyn-fusion = lib.warn "'zyn-fusion' has been renamed to/replaced by 'zynaddsubfx'" zynaddsubfx; # Converted to warn 2024-11-28
 
   inherit (stdenv.hostPlatform) system; # Added 2021-10-22
   inherit (stdenv) buildPlatform hostPlatform targetPlatform; # Added 2023-01-09
