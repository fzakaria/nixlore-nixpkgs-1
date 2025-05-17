From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapcraft: make SSL certs available during tests
Date: Sat, 17 May 2025 20:52:52 +0000
Message-ID: <408129.patch.4b8b2f3470d1@nixpkgs.nixlore.dev>
In-Reply-To: <408129@nixpkgs.nixlore.dev>
References: <408129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408129/commits/4b8b2f3470d19763e036e397f6d3f62b2915dffd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://hydra.nixos.org/build/297090643/nixlog/2

ZHF #403336

(cherry picked from commit 7947814a841e3340883e68a174967fc3066fff69)
---
 pkgs/by-name/sn/snapcraft/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index d4fad21c4c4e..de6d5b213dd4 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -7,6 +7,7 @@
   nix-update-script,
   python3Packages,
   squashfsTools,
+  cacert,
   stdenv,
   writableTmpDirAsHomeHook,
 }:
@@ -118,6 +119,11 @@ python3Packages.buildPythonApplication rec {
     wrapProgram $out/bin/snapcraft --prefix PATH : ${squashfsTools}/bin
   '';
 
+  preCheck = ''
+    # _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+  '';
+
   nativeCheckInputs =
     with python3Packages;
     [
