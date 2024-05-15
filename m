From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: prevent install phase from touching files outside of Nix store
Date: Wed, 15 May 2024 11:32:43 +0000
Message-ID: <311918.patch.7121a06f6bb6@nixpkgs.nixlore.dev>
In-Reply-To: <311918@nixpkgs.nixlore.dev>
References: <311918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311918/commits/7121a06f6bb61927e7512762dd43dc6bbba4e08a
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it detects, for example Ubuntu, it makes assumptions about the
installation paths.

While this doesn't happen when the build system is NixOS, it does happen
when trying to build something like nixos-images with Nix on, for
example, Ubuntu. I encountered this when trying to deploy NixOS VMs
using nixos-anywhere from a Ubuntu machine.
---
 pkgs/os-specific/linux/zfs/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index c0ff834cb34a..86443725091c 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -120,6 +120,7 @@ let
 
     configureFlags = [
       "--with-config=${configFile}"
+      "--with-vendor=nixos"
       "--with-tirpc=1"
       (lib.withFeatureAs (buildUser && enablePython) "python" python3.interpreter)
     ] ++ optionals buildUser [
