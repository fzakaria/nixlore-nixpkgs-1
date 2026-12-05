From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssh: fix unpatched shebang for ssh-copy-id
Date: Sat, 05 Dec 2026 19:37:00 +0000
Message-ID: <598073.patch.6ba3be4675b5@nixpkgs.nixlore.dev>
In-Reply-To: <598073@nixpkgs.nixlore.dev>
References: <598073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598073/commits/6ba3be4675b5571e2615b82f1850af8f144a5bef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bashNonInteractive is not available on all platforms, make
a best effort.
---
 pkgs/tools/networking/openssh/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 10a4820140f7..bffd54115ebe 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -34,6 +34,7 @@
   withLdns ? false,
   withSelinux ? false,
   libselinux,
+  bashNonInteractive,
   krb5,
   libfido2,
   libxcrypt,
@@ -110,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withLdns ldns
   ++ lib.optional withPAM pam
   ++ lib.optional withSelinux libselinux
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive
   ++ lib.optionals withAudit [
     audit
     libcap_ng
