From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: enable to set START_DELAY from NixOS module
Date: Wed, 12 Feb 2025 12:14:56 +0000
Message-ID: <381439.patch.9b87702839a0@nixpkgs.nixlore.dev>
In-Reply-To: <381439@nixpkgs.nixlore.dev>
References: <381439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381439/commits/9b87702839a0ac51dabff09a4e458388c0af1c60
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to f9ae842f. The NixOS module already provides that
option since 2a848b37, but it never worked until now.

Also, I've added a comment to add some explicitly.
---
 pkgs/development/libraries/libvirt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index d5c6f1b6cf17..e83fd20e995f 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -352,11 +352,14 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/bin/virt-xml-validate \
       --replace xmllint ${libxml2}/bin/xmllint
 
+    # Enable to set some options from the corresponding NixOS module (or other
+    # places) via environment variables.
     substituteInPlace $out/libexec/libvirt-guests.sh \
       --replace 'ON_BOOT="start"'       'ON_BOOT=''${ON_BOOT:-start}' \
       --replace 'ON_SHUTDOWN="suspend"' 'ON_SHUTDOWN=''${ON_SHUTDOWN:-suspend}' \
       --replace 'PARALLEL_SHUTDOWN=0'   'PARALLEL_SHUTDOWN=''${PARALLEL_SHUTDOWN:-0}' \
       --replace 'SHUTDOWN_TIMEOUT=300'  'SHUTDOWN_TIMEOUT=''${SHUTDOWN_TIMEOUT:-300}' \
+      --replace 'START_DELAY=0'         'START_DELAY=''${START_DELAY:-0}' \
       --replace "$out/bin"              '${gettext}/bin' \
       --replace 'lock/subsys'           'lock' \
       --replace 'gettext.sh'            'gettext.sh
