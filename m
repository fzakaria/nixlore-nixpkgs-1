From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neomutt: add `smime_keys` optional
Date: Wed, 28 Aug 2024 05:42:44 +0000
Message-ID: <337872.patch.f9b42e36aa71@nixpkgs.nixlore.dev>
In-Reply-To: <337872@nixpkgs.nixlore.dev>
References: <337872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337872/commits/f9b42e36aa71d2a58ab182381bf7cc073ae3d180
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 .../applications/networking/mailreaders/neomutt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index bc6dc831865f..5a94137ea2f3 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -31,6 +31,7 @@
   enableZstd ? true,
   enableMixmaster ? false,
   enableLua ? false,
+  enableSmimeKeys ? true,
   withContrib ? true,
 }:
 
@@ -118,6 +119,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       wrapProgram "$out/bin/neomutt" --prefix PATH : "$out/libexec/neomutt"
     ''
+    + lib.optionalString enableSmimeKeys ''
+      install -m 755 $src/contrib/smime_keys $out/bin;
+      substituteInPlace $out/bin/smime_keys \
+        --replace-fail '/usr/bin/openssl' '${openssl}/bin/openssl';
+    ''
     # https://github.com/neomutt/neomutt-contrib
     # Contains vim-keys, keybindings presets and more.
     + lib.optionalString withContrib "${lib.getExe lndir} ${finalAttrs.passthru.contrib} $out/share/doc/neomutt";
