From: "Friedrich Altheide" <11352905+FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] virtualboxGuestAdditions: disable more includes
Date: Sat, 08 Jun 2024 16:21:16 +0000
Message-ID: <318311.patch.e51e00ddd30b@nixpkgs.nixlore.dev>
In-Reply-To: <318311@nixpkgs.nixlore.dev>
References: <318311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318311/commits/e51e00ddd30be7a8372adbb4375792e92dbd33ce
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/guest-additions/builder.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index 2eaaba91d883..6ae59040efc4 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -79,6 +79,8 @@ in stdenv.mkDerivation (finalAttrs: {
       VBOX_USE_SYSTEM_XORG_HEADERS := 1
       VBOX_USE_SYSTEM_GL_HEADERS := 1
       VBOX_NO_LEGACY_XORG_X11 := 1
+      SDK_VBoxLibPng_INCS :=
+      SDK_VBoxLibXml2_INCS :=
 
       SDK_VBoxOpenSslStatic_INCS := ${openssl.dev}/include/ssl
 
