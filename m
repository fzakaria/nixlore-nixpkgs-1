From: "Ethan Turkeltaub" <ethan.turkeltaub@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] credo: init at 1.7.4
Date: Wed, 21 Feb 2024 15:07:12 +0000
Message-ID: <290445.patch.ec4864619551@nixpkgs.nixlore.dev>
In-Reply-To: <290445@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445/commits/ec4864619551d66588840cccf09ac52b47f18b70
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/credo/01-ansi-colors.diff    |  8 +++
 .../beam-modules/credo/default.nix            | 57 +++++++++++++++++++
 pkgs/development/beam-modules/default.nix     |  2 +
 pkgs/top-level/all-packages.nix               |  3 +-
 4 files changed, 69 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/beam-modules/credo/01-ansi-colors.diff
 create mode 100644 pkgs/development/beam-modules/credo/default.nix

diff --git a/pkgs/development/beam-modules/credo/01-ansi-colors.diff b/pkgs/development/beam-modules/credo/01-ansi-colors.diff
new file mode 100644
index 000000000000..1c24123dd058
--- /dev/null
+++ b/pkgs/development/beam-modules/credo/01-ansi-colors.diff
@@ -0,0 +1,8 @@
+diff --git a/config/config.exs b/config/config.exs
+index e69de29b..0d6ef317 100644
+--- a/config/config.exs
++++ b/config/config.exs
+@@ -0,0 +1,3 @@
++import Config
++
++config :elixir, ansi_enabled: true
diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
new file mode 100644
index 000000000000..bfda8bfbe7c4
--- /dev/null
+++ b/pkgs/development/beam-modules/credo/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, fetchFromGitHub
+, makeWrapper
+, beamPackages
+, elixir
+, erlang
+, rebar3
+, ...
+}:
+
+beamPackages.mixRelease rec {
+  pname = "credo";
+  version = "1.7.4";
+
+  inherit elixir;
+
+  buildInputs = [ erlang ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "rrrene";
+    repo = "credo";
+    rev = "v${version}";
+    hash = "sha256-C3/h0nc0r1CWxRwXIccFjlIRdOoh9NyDTV62VZgUU7k=";
+  };
+
+  patches = [ ./01-enable-ansi.diff ];
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    pname = "mix-deps-${pname}";
+    inherit src version;
+    sha256 = "sha256-nhTmH5FkZDVbjIVtYSfbQJ44fu/LRLLbGwEE3EriSTs=";
+  };
+
+  installPhase = ''
+    mix escript.build
+
+    mkdir -p $out/bin
+    mv ./credo $out/bin
+  '';
+
+  preFixup = ''
+    wrapProgram $out/bin/credo \
+      --suffix PATH : ${lib.makeBinPath [ elixir ]} \
+      --set MIX_REBAR3 ${rebar3}/bin/rebar3 \
+      --set color_prompt yes
+  '';
+
+  meta = with lib; {
+    homepage = "http://credo-ci.org/";
+    description = "A static code analysis tool for the Elixir language with a focus on code consistency and teaching.";
+    platforms = platforms.unix;
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ ethnt ];
+  };
+}
diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 791f596be416..465b6cfc85c8 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -38,6 +38,8 @@ let
       fetchMixDeps = callPackage ./fetch-mix-deps.nix { };
       mixRelease = callPackage ./mix-release.nix { };
 
+      credo = callPackage ./credo { };
+
       erlang-ls = callPackage ./erlang-ls { };
       erlfmt = callPackage ./erlfmt { };
       elvis-erlang = callPackage ./elvis-erlang { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 228aa055d364..240ecbb3ee02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17520,7 +17520,8 @@ with pkgs;
     erlang-ls erlfmt elvis-erlang
     rebar rebar3 rebar3WithPlugins
     fetchHex
-    lfe lfe_2_1;
+    lfe lfe_2_1
+    credo;
   beamPackages = beam.packages.erlang // { __attrsFailEvaluation = true; };
 
   expr = callPackage ../development/interpreters/expr { };
