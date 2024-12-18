From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Wed, 18 Dec 2024 15:55:33 +0000
Message-ID: <360140.rc1890473182@nixpkgs.nixlore.dev>
In-Reply-To: <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1890473182
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -219,28 +246,70 @@ in {
> [...]
> +    systemd.services = lib.mkMerge [
> +      (lib.mkIf cfg.master.enable {
> +        mfs-master = systemdService "master" {
> +          TimeoutStartSec = 1800;
> +          TimeoutStopSec = 1800;
> +          Restart = "on-failure";
> +          User = mfsUser;
> +          preStart = lib.mkIf cfg.master.autoInit "${initTool}/bin/mfsmaster-init";

This ends up in the `serviceConfig` where it gets ignored.

We should also modify the test to run it with `autoInit`:
```
diff --git a/nixos/tests/moosefs.nix b/nixos/tests/moosefs.nix
index 0dc08748b828..440795959c71 100644
--- a/nixos/tests/moosefs.nix
+++ b/nixos/tests/moosefs.nix
@@ -9,6 +9,7 @@ let
     services.moosefs.master = {
       enable = true;
       openFirewall = true;
+      autoInit = true;
       exports = [
         "* / rw,alldirs,admin,maproot=0:0"
         "* . rw"
@@ -66,8 +67,6 @@ in {
     # prepare master server
     master.start()
     master.wait_for_unit("multi-user.target")
-    master.succeed("mfsmaster-init")
-    master.succeed("systemctl restart mfs-master")
     master.wait_for_unit("mfs-master.service")
 
     metalogger.wait_for_unit("mfs-metalogger.service")
```
