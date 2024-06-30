From: "charB66" <commit.slacked102@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] fix: nixfmt in order to pass check
Date: Sun, 30 Jun 2024 13:34:07 +0000
Message-ID: <323585.patch.c00839275f60@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585/commits/c00839275f604ecf3a83062218dcb6e00ac26830
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 516 +++++++++-----------------------------
 1 file changed, 121 insertions(+), 395 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index fb88ea3fed3b..c053571e2e5d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1,74 +1,51 @@
-/*
-  List of maintainer teams.
-    name = {
-      # Required
-      members = [ maintainer1 maintainer2 ];
-      scope = "Maintain foo packages.";
-      shortName = "foo";
-      # Optional
-      enableFeatureFreezePing = true;
-      githubTeams = [ "my-subsystem" ];
-    };
-
-  where
-
-  - `members` is the list of maintainers belonging to the group,
-  - `scope` describes the scope of the group.
-  - `shortName` short human-readable name
-  - `enableFeatureFreezePing` will ping this team during the Feature Freeze announcements on releases
-    - There is limited mention capacity in a single post, so this should be reserved for critical components
-      or larger ecosystems within nixpkgs.
-  - `githubTeams` will ping specified GitHub teams as well
-
-  More fields may be added in the future.
-
-  When editing this file:
-   * keep the list alphabetically sorted
-   * test the validity of the format with:
-       nix-build lib/tests/teams.nix
+/* List of maintainer teams.
+     name = {
+       # Required
+       members = [ maintainer1 maintainer2 ];
+       scope = "Maintain foo packages.";
+       shortName = "foo";
+       # Optional
+       enableFeatureFreezePing = true;
+       githubTeams = [ "my-subsystem" ];
+     };
+
+   where
+
+   - `members` is the list of maintainers belonging to the group,
+   - `scope` describes the scope of the group.
+   - `shortName` short human-readable name
+   - `enableFeatureFreezePing` will ping this team during the Feature Freeze announcements on releases
+     - There is limited mention capacity in a single post, so this should be reserved for critical components
+       or larger ecosystems within nixpkgs.
+   - `githubTeams` will ping specified GitHub teams as well
+
+   More fields may be added in the future.
+
+   When editing this file:
+    * keep the list alphabetically sorted
+    * test the validity of the format with:
+        nix-build lib/tests/teams.nix
 */
 
 { lib }:
-with lib.maintainers;
-{
+with lib.maintainers; {
   acme = {
-    members = [
-      aanderse
-      arianvp
-      emily
-      flokli
-      m1cr0man
-    ];
+    members = [ aanderse arianvp emily flokli m1cr0man ];
     scope = "Maintain ACME-related packages and modules.";
     shortName = "ACME";
     enableFeatureFreezePing = true;
   };
 
   bazel = {
-    members = [
-      mboes
-      uri-canva
-      cbley
-      olebedev
-      groodt
-      aherrmann
-      ylecornec
-    ];
+    members = [ mboes uri-canva cbley olebedev groodt aherrmann ylecornec ];
     scope = "Bazel build tool & related tools https://bazel.build/";
     shortName = "Bazel";
     enableFeatureFreezePing = true;
   };
 
   beam = {
-    members = [
-      ankhers
-      Br1ght0ne
-      DianaOlympos
-      gleber
-      happysalada
-      minijackson
-      yurrriq
-    ];
+    members =
+      [ ankhers Br1ght0ne DianaOlympos gleber happysalada minijackson yurrriq ];
     githubTeams = [ "beam" ];
     scope = "Maintain BEAM-related packages and modules.";
     shortName = "BEAM";
@@ -77,19 +54,13 @@ with lib.maintainers;
 
   bitnomial = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      cdepillabout
-      wraithm
-    ];
+    members = [ cdepillabout wraithm ];
     scope = "Group registration for packages maintained by Bitnomial.";
     shortName = "Bitnomial employees";
   };
 
   blockchains = {
-    members = [
-      mmahut
-      RaghavSood
-    ];
+    members = [ mmahut RaghavSood ];
     scope = "Maintain Blockchain packages and modules.";
     shortName = "Blockchains";
   };
@@ -101,42 +72,28 @@ with lib.maintainers;
   };
 
   buildbot = {
-    members = [
-      lopsided98
-      mic92
-      zowoq
-    ];
+    members = [ lopsided98 mic92 zowoq ];
     scope = "Maintain Buildbot CI framework";
     shortName = "Buildbot";
   };
 
   c = {
-    members = [
-      matthewbauer
-      mic92
-    ];
+    members = [ matthewbauer mic92 ];
     scope = "Maintain C libraries and tooling.";
     shortName = "C";
     enableFeatureFreezePing = true;
   };
 
   c3d2 = {
-    members = [
-      astro
-      SuperSandro2000
-      revol-xut
-      oxapentane
-    ];
+    members = [ astro SuperSandro2000 revol-xut oxapentane ];
     scope = "Maintain packages used in the C3D2 hackspace";
     shortName = "c3d2";
   };
 
   cinnamon = {
-    members = [
-      bobby285271
-      mkg20001
-    ];
-    scope = "Maintain Cinnamon desktop environment and applications made by the Linux Mint team.";
+    members = [ bobby285271 mkg20001 ];
+    scope =
+      "Maintain Cinnamon desktop environment and applications made by the Linux Mint team.";
     shortName = "Cinnamon";
     enableFeatureFreezePing = true;
   };
@@ -170,11 +127,7 @@ with lib.maintainers;
   };
 
   cuda = {
-    members = [
-      connorbaker
-      samuela
-      SomeoneSerge
-    ];
+    members = [ connorbaker samuela SomeoneSerge ];
     scope = "Maintain CUDA-enabled packages";
     shortName = "Cuda";
     githubTeams = [ "cuda-maintainers" ];
@@ -183,29 +136,20 @@ with lib.maintainers;
   darwin = {
     members = [ toonn ];
     githubTeams = [ "darwin-maintainers" ];
-    scope = "Maintain Darwin compatibility of packages and Darwin-only packages.";
+    scope =
+      "Maintain Darwin compatibility of packages and Darwin-only packages.";
     shortName = "Darwin";
     enableFeatureFreezePing = true;
   };
 
   cosmopolitan = {
-    members = [
-      bbjubjub
-      tomberek
-    ];
+    members = [ bbjubjub tomberek ];
     scope = "Maintain the Cosmopolitan LibC and related programs.";
     shortName = "Cosmopolitan";
   };
 
   dotnet = {
-    members = [
-      mdarocha
-      corngood
-      ggg
-      raphaelr
-      jamiemagee
-      anpin
-    ];
+    members = [ mdarocha corngood ggg raphaelr jamiemagee anpin ];
     scope = "Maintainers of the .NET build tools and packages";
     shortName = "dotnet";
   };
@@ -219,39 +163,29 @@ with lib.maintainers;
 
   deshaw = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      de11n
-      invokes-su
-    ];
-    scope = "Group registration for D. E. Shaw employees who collectively maintain packages.";
+    members = [ de11n invokes-su ];
+    scope =
+      "Group registration for D. E. Shaw employees who collectively maintain packages.";
     shortName = "D. E. Shaw employees";
   };
 
   determinatesystems = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      cole-h
-      grahamc
-    ];
-    scope = "Group registration for packages maintained by Determinate Systems.";
+    members = [ cole-h grahamc ];
+    scope =
+      "Group registration for packages maintained by Determinate Systems.";
     shortName = "Determinate Systems employees";
   };
 
   dhall = {
-    members = [
-      Gabriella439
-      ehmry
-    ];
+    members = [ Gabriella439 ehmry ];
     scope = "Maintain Dhall and related packages.";
     shortName = "Dhall";
     enableFeatureFreezePing = true;
   };
 
   docker = {
-    members = [
-      roberth
-      utdemir
-    ];
+    members = [ roberth utdemir ];
     scope = "Maintain Docker and related tools.";
     shortName = "DockerTools";
   };
@@ -281,22 +215,15 @@ with lib.maintainers;
   # Dummy group for the "everyone else" section
   feature-freeze-everyone-else = {
     members = [ ];
-    githubTeams = [
-      "nixpkgs-committers"
-      "release-engineers"
-    ];
-    scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
+    githubTeams = [ "nixpkgs-committers" "release-engineers" ];
+    scope =
+      "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
     shortName = "Everyone else";
     enableFeatureFreezePing = true;
   };
 
   flutter = {
-    members = [
-      mkg20001
-      RossComputerGuy
-      FlafyDev
-      hacker1024
-    ];
+    members = [ mkg20001 RossComputerGuy FlafyDev hacker1024 ];
     scope = "Maintain Flutter and Dart-related packages and build tools";
     shortName = "flutter";
     enableFeatureFreezePing = false;
@@ -305,15 +232,9 @@ with lib.maintainers;
 
   flyingcircus = {
     # Verify additions by approval of an already existing member of the team.
-    members = [
-      theuni
-      dpausp
-      frlan
-      leona
-      osnyx
-      ma27
-    ];
-    scope = "Team for Flying Circus employees who collectively maintain packages.";
+    members = [ theuni dpausp frlan leona osnyx ma27 ];
+    scope =
+      "Team for Flying Circus employees who collectively maintain packages.";
     shortName = "Flying Circus employees";
   };
 
@@ -327,7 +248,8 @@ with lib.maintainers;
       # Not in the maintainer list
       # Sereja313
     ];
-    scope = "Tentative Nix formatter team to be established in https://github.com/NixOS/rfcs/pull/166";
+    scope =
+      "Tentative Nix formatter team to be established in https://github.com/NixOS/rfcs/pull/166";
     shortName = "Nix formatter team";
   };
 
@@ -339,33 +261,20 @@ with lib.maintainers;
 
   fslabs = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      greaka
-      lpostula
-    ];
-    scope = "Group registration for packages maintained by Foresight Spatial Labs.";
+    members = [ greaka lpostula ];
+    scope =
+      "Group registration for packages maintained by Foresight Spatial Labs.";
     shortName = "Foresight Spatial Labs employees";
   };
 
   gcc = {
-    members = [
-      synthetica
-      vcunat
-      ericson2314
-    ];
+    members = [ synthetica vcunat ericson2314 ];
     scope = "Maintain GCC (GNU Compiler Collection) compilers";
     shortName = "GCC";
   };
 
   geospatial = {
-    members = [
-      imincik
-      l0b0
-      nh2
-      nialov
-      sikmir
-      willcohen
-    ];
+    members = [ imincik l0b0 nh2 nialov sikmir willcohen ];
     githubTeams = [ "geospatial" ];
     scope = "Maintain geospatial packages.";
     shortName = "Geospatial";
@@ -373,25 +282,13 @@ with lib.maintainers;
   };
 
   gitlab = {
-    members = [
-      globin
-      krav
-      talyz
-      yayayayaka
-    ];
+    members = [ globin krav talyz yayayayaka ];
     scope = "Maintain gitlab packages.";
     shortName = "gitlab";
   };
 
   golang = {
-    members = [
-      kalbasit
-      katexochen
-      mic92
-      zowoq
-      qbit
-      mfrw
-    ];
+    members = [ kalbasit katexochen mic92 zowoq qbit mfrw ];
     githubTeams = [ "golang" ];
     scope = "Maintain Golang compilers.";
     shortName = "Go";
@@ -399,12 +296,7 @@ with lib.maintainers;
   };
 
   gnome = {
-    members = [
-      bobby285271
-      hedning
-      jtojnar
-      dasj19
-    ];
+    members = [ bobby285271 hedning jtojnar dasj19 ];
     githubTeams = [ "gnome" ];
     scope = "Maintain GNOME desktop environment and platform.";
     shortName = "GNOME";
@@ -412,25 +304,13 @@ with lib.maintainers;
   };
 
   graalvm-ce = {
-    members = [
-      bandresen
-      hlolli
-      glittershark
-      ericdallo
-      thiagokokada
-    ];
+    members = [ bandresen hlolli glittershark ericdallo thiagokokada ];
     scope = "Maintain GraalVM Community Edition packages.";
     shortName = "GraalVM-CE";
   };
 
   haskell = {
-    members = [
-      cdepillabout
-      expipiplus1
-      maralorn
-      ncfavier
-      sternenseemann
-    ];
+    members = [ cdepillabout expipiplus1 maralorn ncfavier sternenseemann ];
     githubTeams = [ "haskell" ];
     scope = "Maintain Haskell packages and infrastructure.";
     shortName = "Haskell";
@@ -439,20 +319,13 @@ with lib.maintainers;
 
   helsinki-systems = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      das_j
-      conni2461
-    ];
+    members = [ das_j conni2461 ];
     scope = "Group registration for packages maintained by Helsinki Systems";
     shortName = "Helsinki Systems employees";
   };
 
   home-assistant = {
-    members = [
-      fab
-      hexa
-      mic92
-    ];
+    members = [ fab hexa mic92 ];
     scope = "Maintain the Home Assistant ecosystem";
     shortName = "Home Assistant";
   };
@@ -464,45 +337,25 @@ with lib.maintainers;
   };
 
   iog = {
-    members = [
-      cleverca22
-      disassembler
-      manveru
-      nrdxp
-    ];
+    members = [ cleverca22 disassembler manveru nrdxp ];
     scope = "Input-Output Global employees, which maintain critical software";
     shortName = "Input-Output Global employees";
   };
 
   jitsi = {
-    members = [
-      cleeyv
-      ryantm
-      lassulus
-      yayayayaka
-      asymmetric
-    ];
+    members = [ cleeyv ryantm lassulus yayayayaka asymmetric ];
     scope = "Maintain Jitsi.";
     shortName = "Jitsi";
   };
 
   jupyter = {
-    members = [
-      GaetanLepage
-      natsukium
-      thomasjm
-    ];
+    members = [ GaetanLepage natsukium thomasjm ];
     scope = "Maintain Jupyter and related packages.";
     shortName = "Jupyter";
   };
 
   kubernetes = {
-    members = [
-      johanot
-      offline
-      saschagrunert
-      srhb
-    ];
+    members = [ johanot offline saschagrunert srhb ];
     scope = "Maintain the Kubernetes package and module";
     shortName = "Kubernetes";
   };
@@ -523,34 +376,19 @@ with lib.maintainers;
   };
 
   libretro = {
-    members = [
-      aanderse
-      edwtjo
-      thiagokokada
-    ];
+    members = [ aanderse edwtjo thiagokokada ];
     scope = "Maintain Libretro, RetroArch and related packages.";
     shortName = "Libretro";
   };
 
   linux-kernel = {
-    members = [
-      TredwellGit
-      ma27
-      nequissimus
-      qyliss
-    ];
+    members = [ TredwellGit ma27 nequissimus qyliss ];
     scope = "Maintain the Linux kernel.";
     shortName = "Linux Kernel";
   };
 
   lisp = {
-    members = [
-      raskin
-      lukego
-      nagy
-      uthar
-      hraban
-    ];
+    members = [ raskin lukego nagy uthar hraban ];
     githubTeams = [ "lisp" ];
     scope = "Maintain the Lisp ecosystem.";
     shortName = "lisp";
@@ -582,11 +420,9 @@ with lib.maintainers;
 
   lumiguide = {
     # Verify additions by approval of an already existing member of the team.
-    members = [
-      roelvandijk
-      lucus16
-    ];
-    scope = "Group registration for LumiGuide employees who collectively maintain packages.";
+    members = [ roelvandijk lucus16 ];
+    scope =
+      "Group registration for LumiGuide employees who collectively maintain packages.";
     shortName = "Lumiguide employees";
   };
 
@@ -606,13 +442,7 @@ with lib.maintainers;
   };
 
   lxc = {
-    members = [
-      aanderse
-      adamcstephens
-      jnsgruk
-      megheaiulian
-      mkg20001
-    ];
+    members = [ aanderse adamcstephens jnsgruk megheaiulian mkg20001 ];
     scope = "All things linuxcontainers. LXC, Incus, LXD and related packages.";
     shortName = "lxc";
   };
@@ -626,99 +456,61 @@ with lib.maintainers;
   };
 
   marketing = {
-    members = [
-      garbas
-      tomberek
-    ];
+    members = [ garbas tomberek ];
     scope = "Marketing of Nix/NixOS/nixpkgs.";
     shortName = "Marketing";
     enableFeatureFreezePing = true;
   };
 
   mate = {
-    members = [
-      bobby285271
-      j03
-      romildo
-    ];
+    members = [ bobby285271 j03 romildo ];
     scope = "Maintain Mate desktop environment and related packages.";
     shortName = "MATE";
     enableFeatureFreezePing = true;
   };
 
   matrix = {
-    members = [
-      ma27
-      fadenb
-      mguentner
-      ralith
-      dandellion
-      sumnerevans
-      nickcao
-      teutat3s
-    ];
+    members =
+      [ ma27 fadenb mguentner ralith dandellion sumnerevans nickcao teutat3s ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
     shortName = "Matrix";
   };
 
   minimal-bootstrap = {
-    members = [
-      alejandrosame
-      artturin
-      emilytrau
-      ericson2314
-      jk
-      siraben
-    ];
+    members = [ alejandrosame artturin emilytrau ericson2314 jk siraben ];
     scope = "Maintain the minimal-bootstrap toolchain and related packages.";
     shortName = "Minimal Bootstrap";
   };
 
   mercury = {
-    members = [
-      _9999years
-      Gabriella439
-    ];
+    members = [ _9999years Gabriella439 ];
     scope = "Group registry for packages maintained by Mercury";
     shortName = "Mercury Employees";
   };
 
   nix = {
-    members = [
-      eelco
-      grahamc
-      pierron
-    ];
+    members = [ eelco grahamc pierron ];
     scope = "Maintain the Nix package manager.";
     shortName = "Nix/nix-cli ecosystem";
     enableFeatureFreezePing = true;
   };
 
   lix = {
-    members = [
-      raitobezarius
-      qyriad
-    ];
+    members = [ raitobezarius qyriad ];
     scope = "Maintain the Lix package manager inside of Nixpkgs.";
     shortName = "Lix ecosystem";
     enableFeatureFreezePing = true;
   };
 
   module-system = {
-    members = [
-      infinisil
-      roberth
-    ];
+    members = [ infinisil roberth ];
     scope = "Maintain the Nixpkgs module system.";
     shortName = "Module system";
     enableFeatureFreezePing = true;
   };
 
   node = {
-    members = [
-      lilyinstarlight
-      winter
-    ];
+    members = [ lilyinstarlight winter ];
     scope = "Maintain Node.js runtimes and build tooling.";
     shortName = "Node.js";
     enableFeatureFreezePing = true;
@@ -743,17 +535,11 @@ with lib.maintainers;
     shortName = "OroraTech GmbH. employees";
     scope = "Team for packages maintained by employees of OroraTech GmbH.";
     # Edits to this list should only be done by an already existing member.
-    members = [
-      kip93
-      victormeriqui
-    ];
+    members = [ kip93 victormeriqui ];
   };
 
   pantheon = {
-    members = [
-      davidak
-      bobby285271
-    ];
+    members = [ davidak bobby285271 ];
     githubTeams = [ "pantheon" ];
     scope = "Maintain Pantheon desktop environment and platform.";
     shortName = "Pantheon";
@@ -768,13 +554,7 @@ with lib.maintainers;
   };
 
   php = {
-    members = [
-      aanderse
-      drupol
-      ma27
-      patka
-      talyz
-    ];
+    members = [ aanderse drupol ma27 patka talyz ];
     githubTeams = [ "php" ];
     scope = "Maintain PHP related packages and extensions.";
     shortName = "PHP";
@@ -782,10 +562,7 @@ with lib.maintainers;
   };
 
   podman = {
-    members = [
-      saschagrunert
-      vdemeester
-    ];
+    members = [ saschagrunert vdemeester ];
     githubTeams = [ "podman" ];
     scope = "Maintain Podman and CRI-O related packages and modules.";
     shortName = "Podman";
@@ -793,54 +570,36 @@ with lib.maintainers;
 
   postgres = {
     members = [ thoughtpolice ];
-    scope = "Maintain the PostgreSQL package and plugins along with the NixOS module.";
+    scope =
+      "Maintain the PostgreSQL package and plugins along with the NixOS module.";
     shortName = "PostgreSQL";
   };
 
   python = {
-    members = [
-      hexa
-      natsukium
-    ];
+    members = [ hexa natsukium ];
     scope = "Maintain the Python interpreter and related packages.";
     shortName = "Python";
     enableFeatureFreezePing = true;
   };
 
   qt-kde = {
-    members = [
-      ilya-fedin
-      k900
-      LunNova
-      mjm
-      nickcao
-      SuperSandro2000
-      ttuegel
-    ];
+    members = [ ilya-fedin k900 LunNova mjm nickcao SuperSandro2000 ttuegel ];
     githubTeams = [ "qt-kde" ];
-    scope = "Maintain the Qt framework, KDE application suite, Plasma desktop environment and related projects.";
+    scope =
+      "Maintain the Qt framework, KDE application suite, Plasma desktop environment and related projects.";
     shortName = "Qt / KDE";
     enableFeatureFreezePing = true;
   };
 
   r = {
-    members = [
-      b-rodrigues
-      bcdarwin
-      jbedo
-      kupac
-    ];
+    members = [ b-rodrigues bcdarwin jbedo kupac ];
     scope = "Maintain the R programming language and related packages.";
     shortName = "R";
     enableFeatureFreezePing = true;
   };
 
   redcodelabs = {
-    members = [
-      unrooted
-      wr0belj
-      wintrmvte
-    ];
+    members = [ unrooted wr0belj wintrmvte ];
     scope = "Maintain Red Code Labs related packages and modules.";
     shortName = "Red Code Labs";
   };
@@ -853,11 +612,7 @@ with lib.maintainers;
   };
 
   rocm = {
-    members = [
-      Madouura
-      Flakebi
-      mschwaig
-    ];
+    members = [ Madouura Flakebi mschwaig ];
     githubTeams = [ "rocm-maintainers" ];
     scope = "Maintain ROCm and related packages.";
     shortName = "ROCm";
@@ -871,13 +626,7 @@ with lib.maintainers;
   };
 
   rust = {
-    members = [
-      figsoda
-      mic92
-      tjni
-      winter
-      zowoq
-    ];
+    members = [ figsoda mic92 tjni winter zowoq ];
     githubTeams = [ "rust" ];
     scope = "Maintain the Rust compiler toolchain and nixpkgs integration.";
     shortName = "Rust";
@@ -885,13 +634,9 @@ with lib.maintainers;
   };
 
   sage = {
-    members = [
-      timokau
-      omasanori
-      raskin
-      collares
-    ];
-    scope = "Maintain SageMath and the dependencies that are likely to break it.";
+    members = [ timokau omasanori raskin collares ];
+    scope =
+      "Maintain SageMath and the dependencies that are likely to break it.";
     shortName = "SageMath";
   };
 
@@ -910,17 +655,13 @@ with lib.maintainers;
   serokell = {
     # Verify additions by approval of an already existing member of the team.
     members = [ balsoft ];
-    scope = "Group registration for Serokell employees who collectively maintain packages.";
+    scope =
+      "Group registration for Serokell employees who collectively maintain packages.";
     shortName = "Serokell employees";
   };
 
   steam = {
-    members = [
-      atemu
-      eclairevoyant
-      k900
-      mkg20001
-    ];
+    members = [ atemu eclairevoyant k900 mkg20001 ];
     scope = "Maintain steam module and packages";
     shortName = "Steam";
   };
@@ -947,42 +688,27 @@ with lib.maintainers;
   };
 
   vim = {
-    members = [
-      figsoda
-      softinio
-      teto
-    ];
+    members = [ figsoda softinio teto ];
     scope = "Maintain the vim and neovim text editors and related packages.";
     shortName = "Vim/Neovim";
   };
 
   wdz = {
-    members = [
-      n0emis
-      vidister
-      johannwagner
-      yuka
-    ];
-    scope = "Group registration for WDZ GmbH team members who collectively maintain packages.";
+    members = [ n0emis vidister johannwagner yuka ];
+    scope =
+      "Group registration for WDZ GmbH team members who collectively maintain packages.";
     shortName = "WDZ GmbH";
   };
 
   xfce = {
-    members = [
-      bobby285271
-      romildo
-      muscaln
-    ];
+    members = [ bobby285271 romildo muscaln ];
     scope = "Maintain Xfce desktop environment and related packages.";
     shortName = "Xfce";
     enableFeatureFreezePing = true;
   };
 
   zig = {
-    members = [
-      AndersonTorres
-      figsoda
-    ];
+    members = [ AndersonTorres figsoda ];
     scope = "Maintain the Zig compiler toolchain and nixpkgs integration.";
     shortName = "Zig";
     enableFeatureFreezePing = true;
