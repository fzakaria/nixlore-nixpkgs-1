From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Enable systemd-firstboot
Date: Wed, 05 Mar 2025 10:53:43 +0000
Message-ID: <387265.patch.7f3f0fafcd7c@nixpkgs.nixlore.dev>
In-Reply-To: <387265@nixpkgs.nixlore.dev>
References: <387265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387265/commits/7f3f0fafcd7c065583e5b075cf0f00e04638d9e9
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable building the systemd-firstboot executable.

Regarding the previous comment:

> conflicts with the NixOS /etc management

For conflicts to occur with /etc management, systemd-firstboot would
have to be used. However activating the build flag only makes the
executable available but it isn't used anywhere yet.
---
 pkgs/os-specific/linux/systemd/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4036c52d6eca..6faeb413173c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -108,8 +108,7 @@
   withDocumentation ? true,
   withEfi ? stdenv.hostPlatform.isEfi,
   withFido2 ? true,
-  # conflicts with the NixOS /etc management
-  withFirstboot ? false,
+  withFirstboot ? true,
   withGcrypt ? true,
   withHomed ? !stdenv.hostPlatform.isMusl,
   withHostnamed ? true,
