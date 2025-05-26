From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashunit: 0.19.0 -> 0.19.1
Date: Mon, 26 May 2025 07:19:28 +0000
Message-ID: <411036.patch.a2f0a0453dc9@nixpkgs.nixlore.dev>
In-Reply-To: <411036@nixpkgs.nixlore.dev>
References: <411036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411036/commits/a2f0a0453dc9966f52e9304b036ac005ab79827d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashunit/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
index d458858dfdd0..b601f9000c1d 100644
--- a/pkgs/by-name/ba/bashunit/package.nix
+++ b/pkgs/by-name/ba/bashunit/package.nix
@@ -12,19 +12,20 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bashunit";
-  version = "0.19.0";
+  version = "0.19.1";
+
   src = fetchFromGitHub {
     owner = "TypedDevs";
     repo = "bashunit";
     tag = finalAttrs.version;
-    hash = "sha256-EoCCqESzmCW12AuAqA3qh2VcE8gyUPIGJEoCcZhMA/Y=";
+    hash = "sha256-LoPtWf4Vo7hodWa0WJmqYDW7p7xJDrRZ5/qwUy/rB3U=";
     forceFetchGit = true; # needed to include the tests directory for the check phase
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   postConfigure = ''
-    patchShebangs src tests build.sh bashunit
+    patchShebangs tests build.sh bashunit
     substituteInPlace Makefile \
       --replace-fail "SHELL=/bin/bash" "SHELL=${lib.getExe bash}"
   '';
@@ -41,9 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # some tests are currently broken on linux and it is not easy to disable them
-  # reenable them after https://github.com/TypedDevs/bashunit/pull/397 has been merged
-  doCheck = false;
+  doCheck = true;
   nativeCheckInputs = [ which ];
   checkPhase = ''
     runHook preCheck
