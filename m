From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] livebook: move to by-name
Date: Thu, 26 Dec 2024 14:58:09 +0000
Message-ID: <368356.patch.280e6f784555@nixpkgs.nixlore.dev>
In-Reply-To: <368356@nixpkgs.nixlore.dev>
References: <368356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368356/commits/280e6f784555bf7278e9d0538f28982d2c1875c5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livebook/package.nix       | 59 ++++++++++++++++++++++
 pkgs/servers/web-apps/livebook/default.nix | 59 ----------------------
 pkgs/top-level/all-packages.nix            |  2 +-
 3 files changed, 60 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/li/livebook/package.nix
 delete mode 100644 pkgs/servers/web-apps/livebook/default.nix

diff --git a/pkgs/by-name/li/livebook/package.nix b/pkgs/by-name/li/livebook/package.nix
new file mode 100644
index 000000000000..c346aa664be0
--- /dev/null
+++ b/pkgs/by-name/li/livebook/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  beamPackages,
+  makeWrapper,
+  rebar3,
+  elixir,
+  erlang,
+  fetchFromGitHub,
+  nixosTests,
+}:
+beamPackages.mixRelease rec {
+  pname = "livebook";
+  version = "0.14.4";
+
+  inherit elixir;
+
+  buildInputs = [ erlang ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "livebook-dev";
+    repo = "livebook";
+    rev = "v${version}";
+    hash = "sha256-XpBJlPLr7E3OqTnLxnSmKCgDyiU1hT8WfOhWeRGYROA=";
+  };
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    pname = "mix-deps-${pname}";
+    inherit src version;
+    hash = "sha256-jB6IOBX3LwdrEtaWY3gglo1HO2OhdiK8j3BgzfZ1nAU=";
+  };
+
+  postInstall = ''
+    wrapProgram $out/bin/livebook \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          elixir
+          erlang
+        ]
+      } \
+      --set MIX_REBAR3 ${rebar3}/bin/rebar3
+  '';
+
+  passthru.tests = {
+    livebook-service = nixosTests.livebook-service;
+  };
+
+  meta = with lib; {
+    license = licenses.asl20;
+    homepage = "https://livebook.dev/";
+    description = "Automate code & data workflows with interactive Elixir notebooks";
+    maintainers = with maintainers; [
+      munksgaard
+      scvalex
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
deleted file mode 100644
index c346aa664be0..000000000000
--- a/pkgs/servers/web-apps/livebook/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  beamPackages,
-  makeWrapper,
-  rebar3,
-  elixir,
-  erlang,
-  fetchFromGitHub,
-  nixosTests,
-}:
-beamPackages.mixRelease rec {
-  pname = "livebook";
-  version = "0.14.4";
-
-  inherit elixir;
-
-  buildInputs = [ erlang ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  src = fetchFromGitHub {
-    owner = "livebook-dev";
-    repo = "livebook";
-    rev = "v${version}";
-    hash = "sha256-XpBJlPLr7E3OqTnLxnSmKCgDyiU1hT8WfOhWeRGYROA=";
-  };
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    pname = "mix-deps-${pname}";
-    inherit src version;
-    hash = "sha256-jB6IOBX3LwdrEtaWY3gglo1HO2OhdiK8j3BgzfZ1nAU=";
-  };
-
-  postInstall = ''
-    wrapProgram $out/bin/livebook \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          elixir
-          erlang
-        ]
-      } \
-      --set MIX_REBAR3 ${rebar3}/bin/rebar3
-  '';
-
-  passthru.tests = {
-    livebook-service = nixosTests.livebook-service;
-  };
-
-  meta = with lib; {
-    license = licenses.asl20;
-    homepage = "https://livebook.dev/";
-    description = "Automate code & data workflows with interactive Elixir notebooks";
-    maintainers = with maintainers; [
-      munksgaard
-      scvalex
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a11ac299bccd..91030264ae50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1864,7 +1864,7 @@ with pkgs;
 
   kavita = callPackage ../servers/web-apps/kavita { };
 
-  livebook = callPackage ../servers/web-apps/livebook {
+  livebook = callPackage ../by-name/li/livebook/package.nix {
     elixir = elixir_1_17;
     beamPackages = beamPackages.extend (self: super: { elixir = elixir_1_17; });
   };
