From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] avrdude: explain why we don't turn HAVE_LINUXGPIO on
Date: Thu, 11 Apr 2024 04:31:36 +0000
Message-ID: <303276.patch.472fb7ce50ff@nixpkgs.nixlore.dev>
In-Reply-To: <303276@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276/commits/472fb7ce50ffb750e4d4b6d1bb86501133018db2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/avrdude/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
index 31f6f26496e2..423ca7934a94 100644
--- a/pkgs/development/embedded/avrdude/default.nix
+++ b/pkgs/development/embedded/avrdude/default.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ hidapi libusb1 libelf libftdi1 libserialport readline ];
 
+  # Not used:
+  #
+  #   -DHAVE_LINUXGPIO=ON    because it's incompatible with libgpiod 2.x
+  #
   cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DHAVE_LINUXSPI=ON" ]
     ++ lib.optionals docSupport [ "-DBUILD_DOC=ON" ];
 
