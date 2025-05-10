From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/59] swtpm: fix swtpm_setup and swtpm_localca not finding own binaries
Date: Sat, 10 May 2025 08:37:41 +0000
Message-ID: <405825.patch.83d12d0bb7ac@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/83d12d0bb7acf77ac8ee0af8540b9f05119ef469
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for https://github.com/stefanberger/swtpm/issues/795

```
arian@Mac nixpkgs % ./result/bin/swtpm_setup --tpm-state /tmp/lol
Default TPM 'swtpm' could not be found and was not provided using --tpm.
```
---
 pkgs/by-name/sw/swtpm/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index 1aecaf42d476..b29119ec82d9 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -16,6 +16,7 @@
   socat,
   gnutls,
   perl,
+  makeWrapper,
 
   # Tests
   python3,
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl # for pod2man
     python3
     autoreconfHook
+    makeWrapper
   ];
 
   nativeCheckInputs = [
@@ -113,6 +115,12 @@ stdenv.mkDerivation (finalAttrs: {
         'LC_ALL=C.UTF-8 certtool'
   '';
 
+  # Workaround for https://github.com/stefanberger/swtpm/issues/795
+  postFixup = ''
+    wrapProgram "$out/bin/swtpm_localca" --suffix PATH : "$out/bin"
+    wrapProgram "$out/bin/swtpm_setup" --suffix PATH : "$out/bin"
+  '';
+
   doCheck = true;
   enableParallelBuilding = true;
 
