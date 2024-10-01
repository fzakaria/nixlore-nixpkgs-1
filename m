From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oink-solver: init at 1.0.0
Date: Tue, 01 Oct 2024 13:14:55 +0000
Message-ID: <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
In-Reply-To: <345703@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703/commits/7635b05fc1f9ddf4f41da41914d7be6d47d19627
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lace/package.nix        | 10 ++---
 pkgs/by-name/oi/oink-solver/package.nix | 49 +++++++++++++++++++++++++
 2 files changed, 54 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/oi/oink-solver/package.nix

diff --git a/pkgs/by-name/la/lace/package.nix b/pkgs/by-name/la/lace/package.nix
index f7aa8737ba65..0bcdd9ae3d02 100644
--- a/pkgs/by-name/la/lace/package.nix
+++ b/pkgs/by-name/la/lace/package.nix
@@ -5,14 +5,14 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lace";
   version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "trolando";
-    repo = pname;
-    rev = "v${version}";
+    repo = "lace";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-yWlRkEvR7k322MlZVj5X062TsuSquPQd4TmFv7ufUc4=";
   };
 
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/trolando/lace";
     maintainers = [ maintainers.mgttlinger ];
     license = licenses.asl20;
-    platforms = with platforms; linux ++ darwin ++ windows;
+    platforms = platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/oi/oink-solver/package.nix b/pkgs/by-name/oi/oink-solver/package.nix
new file mode 100644
index 000000000000..b0066fc66ade
--- /dev/null
+++ b/pkgs/by-name/oi/oink-solver/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  lace,
+  boost,
+  build-extra-tools ? false,
+  doCheck ? false, # The tests are very memory and computationally intensive
+}:
+
+stdenv.mkDerivation {
+  pname = "oink";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "trolando";
+    repo = "oink";
+    rev = "257d0d088361204449c9bb204b457c2042e26cae";
+    sha256 = "sha256-HpDyDQbng0GfALF0dRcdIAAf6VhG/yfVmQKQPuZx0C0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    lace
+    boost
+  ];
+
+  inherit doCheck;
+
+  postInstall = lib.optionalString build-extra-tools ''
+    install -m755 {nudge,dotty,verify,simple,rngame,stgame,counter_rr,counter_dp,counter_m,counter_core,counter_rob,counter_symsi,counter_ortl,counter_qpt,tc,tc+} $out/bin/
+  '';
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "OINK_BUILD_EXTRA_TOOLS" build-extra-tools)
+    (lib.strings.cmakeBool "OINK_BUILD_TESTS" doCheck)
+  ];
+
+  meta = with lib; {
+    description = "An implementation of modern parity game solvers";
+    homepage = "https://github.com/trolando/oink";
+    maintainers = [ maintainers.mgttlinger ];
+    license = licenses.asl20;
+    platforms = platforms.all;
+    mainProgram = "oink";
+  };
+}
