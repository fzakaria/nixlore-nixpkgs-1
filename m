From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailspring: use replace-fail with substituteInPlace
Date: Mon, 04 Mar 2024 03:27:30 +0000
Message-ID: <293165.patch.7aa9c29cb6ca@nixpkgs.nixlore.dev>
In-Reply-To: <293165@nixpkgs.nixlore.dev>
References: <293165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293165/commits/7aa9c29cb6ca7d78ff491879743a7357f72ef548
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/mailspring/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/linux.nix b/pkgs/applications/networking/mailreaders/mailspring/linux.nix
index d7d974ba66ed..dff8796f6ce2 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/linux.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/linux.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -ar ./usr/share $out
 
     substituteInPlace $out/share/mailspring/resources/app.asar.unpacked/mailsync \
-      --replace dirname ${coreutils}/bin/dirname
+      --replace-fail dirname ${coreutils}/bin/dirname
 
     ln -s $out/share/mailspring/mailspring $out/bin/mailspring
     ln -s ${lib.getLib openssl}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
@@ -87,6 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = /* sh */ ''
     substituteInPlace $out/share/applications/Mailspring.desktop \
-      --replace Exec=mailspring Exec=$out/bin/mailspring
+      --replace-fail Exec=mailspring Exec=$out/bin/mailspring
   '';
 })
