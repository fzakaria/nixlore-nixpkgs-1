From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] borgmatic: add nix-update-script
Date: Tue, 04 Mar 2025 21:14:45 +0000
Message-ID: <387104.patch.cd54ad383e0c@nixpkgs.nixlore.dev>
In-Reply-To: <387104@nixpkgs.nixlore.dev>
References: <387104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387104/commits/cd54ad383e0ca03ce52e38a52f9e8c79adc52b5a
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgmatic/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
index a6c95a39172d..eb52adb119bc 100644
--- a/pkgs/by-name/bo/borgmatic/package.nix
+++ b/pkgs/by-name/bo/borgmatic/package.nix
@@ -4,6 +4,7 @@
   coreutils,
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   fetchPypi,
+  nix-update-script,
   installShellFiles,
   lib,
   python3Packages,
@@ -22,6 +23,8 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-c7FXJ4afbnHHDtVU7QcPM+g1i/IAGJwl1TTHx7eDcIs=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   nativeCheckInputs =
     with python3Packages;
     [
