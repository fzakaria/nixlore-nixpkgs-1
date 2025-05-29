From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: honor the enable option in contents
Date: Thu, 29 May 2025 15:06:54 +0000
Message-ID: <412109.patch.c312e3cc8ba0@nixpkgs.nixlore.dev>
In-Reply-To: <412109@nixpkgs.nixlore.dev>
References: <412109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412109/commits/c312e3cc8ba0f6083af0fe71999696ec7d1c7273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The enable attribute of `boot.initrd.systemd.contents.<name>` was
ignored for building initrd storePaths. This resulted in building
derivations for the initrd even if it was disabled.

Found while testing a to build a nixos system with a kernel without
lodable modules[0]

[0]: https://github.com/NixOS/nixpkgs/pull/411792

(cherry picked from commit 99da5ec2bc2b370f06f9c911af209ad2c5e4661b)
---
 nixos/modules/system/boot/systemd/initrd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 65caee745124..8057ecba1241 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -133,7 +133,9 @@ let
     name = "initrd-${kernel-name}";
     inherit (config.boot.initrd) compressor compressorArgs prepend;
 
-    contents = lib.filter ({ source, ... }: !lib.elem source cfg.suppressedStorePaths) cfg.storePaths;
+    contents = lib.filter (
+      { source, enable, ... }: (!lib.elem source cfg.suppressedStorePaths) && enable
+    ) cfg.storePaths;
   };
 
 in
