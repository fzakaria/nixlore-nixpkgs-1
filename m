From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: update description for services.udev.path
Date: Thu, 14 Dec 2023 14:25:00 +0000
Message-ID: <274236.patch.cb0fb74a2b58@nixpkgs.nixlore.dev>
In-Reply-To: <274236@nixpkgs.nixlore.dev>
References: <274236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274236/commits/cb0fb74a2b58eda5d263f6cb424cfaaee7700940
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.udev.path already contains some defaults, these are however
defined in the module implementation, not options.

Update the description to make this more clear.
---
 nixos/modules/services/hardware/udev.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 08ca7a0d247d..311f60795bae 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -222,6 +222,9 @@ in
         description = lib.mdDoc ''
           Packages added to the {env}`PATH` environment variable when
           executing programs from Udev rules.
+
+          coreutils, gnu{sed,grep}, util-linux and config.systemd.package are
+          automatically included.
         '';
       };
 
