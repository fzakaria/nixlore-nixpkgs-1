From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/version: set os-release BUILD_ID to system.nixos.versionSuffix
Date: Sun, 21 Apr 2024 14:23:35 +0000
Message-ID: <305757.patch.94798cf315ae@nixpkgs.nixlore.dev>
In-Reply-To: <305757@nixpkgs.nixlore.dev>
References: <305757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305757/commits/94798cf315aea864ac05f223e1626626de0819a2
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VERSION_ID already contains the version so having it in BUILD_ID
is redundant.

This also aligns the value with what is documented in

https://www.freedesktop.org/software/systemd/man/latest/os-release.html#BUILD_ID=

> A string uniquely identifying the system image originally used as the
> installation base. In most cases, VERSION_ID or IMAGE_ID+IMAGE_VERSION are
> updated when the entire system image is replaced during an update. BUILD_ID
> may be used in distributions where the original installation image version is
> important: VERSION_ID would change during incremental system updates, but
> BUILD_ID would not. This field is optional.
>
> Examples: "BUILD_ID="2013-03-20.3"", "BUILD_ID=201303203".
---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index d582e0c162de..5dbe3f5670bd 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -25,7 +25,7 @@ let
       VERSION = "${cfg.release} (${cfg.codeName})";
       VERSION_CODENAME = toLower cfg.codeName;
       VERSION_ID = cfg.release;
-      BUILD_ID = cfg.version;
+      BUILD_ID = cfg.versionSuffix;
       PRETTY_NAME = "${cfg.distroName} ${cfg.release} (${cfg.codeName})";
       LOGO = "nix-snowflake";
       HOME_URL = optionalString isNixos "https://nixos.org/";
