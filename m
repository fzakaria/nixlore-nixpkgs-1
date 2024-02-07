From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Wed, 07 Feb 2024 06:10:21 +0000
Message-ID: <286176.rc1480942667@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1480942667
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +            assertion = (fs.overlay.lowerdir != null && fs.overlay.upperdir == null) -> (lib.length fs.overlay.lowerdir) >= 2;
> +            message = "A read only overlay (without an `upperdir`) requires at least 2 `lowerdir`s.";
> +          }
> +        ])
> +        config.fileSystems);
> +
> +      boot.initrd.systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService initrdFileSystems);
> +      systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService userspaceFileSystems);

﻿nikstur: ok I figured out the problem... sorta.

`systemd[1]: local-fs.target: Cannot add dependency job to transaction, deleting job local-fs.target/start again: Unit rw-initrd\x2doverlay.service not found.`

So the problem is that the initrd-overlay's `x-systemd.requires=rw-initrd\x2doverlay.service` doesn't exist in stage 2. Which of course it doesn't; we only make that dep in stage 1 because that's what it's for. But the `Requires=` dependency means that, even though `/initrd-overlay` is already mounted, it still causes `local-fs.target` to be un-start-able. A `Requires=foo.service` dependency means that you don't get started at all if `foo.service` doesn't exist.

The (possibly buggy?) systemd behavior is that _some_ of `local-fs.target`'s dependencies are getting pulled in anyway, but not all of them. So `/userspace-overlay` is being pulled in while `/ro-userspace-overlay` is not. I _think_ the `x-systemd.wanted-by=local-fs.target` option is "fixing" it because it's unintentionally taking advantage of this inconsistency and resulting in `/ro-userspace-overlay` becoming one of the lucky ones that gets pulled in anyway. I'm not exactly sure why systemd is pulling in *some* of these dependencies but not all of them, but regardless, the solution is that we need to not be failing `local-fs.target` with broken `Requires=` dependencies.

If we add the rw service to stage 2 as well, the issue goes away. This could arguably be seen as a good idea anyway, as it more accurately reflects the dependencies in stage 2; I dunno. The alternatives are 1) we could make the service required only by the initrd mount and not the stage 2 mount by adding `requiredBy` to the service instead of `x-systemd.requires` to the mount, or 2) we could weaken the dependency to `x-systemd.wants=${rwService}`

```diff
diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
index 0a08bcc2c136..2a37e398d51e 100644
--- a/nixos/modules/tasks/filesystems/overlayfs.nix
+++ b/nixos/modules/tasks/filesystems/overlayfs.nix
@@ -91,8 +91,6 @@ let
           workdir = prefix + config.overlay.workdir;
         in
         [
-          "x-systemd.wanted-by=local-fs.target"
-          "x-systemd.before=local-fs.target"
           "lowerdir=${lib.concatStringsSep ":" lowerdir}"
         ] ++ lib.optionals (config.overlay.upperdir != null) [
           "upperdir=${upperdir}"
@@ -120,7 +118,6 @@ in
     let
       overlayFileSystems = lib.filterAttrs (_name: fs: (fs.overlay.lowerdir != null)) config.fileSystems;
       initrdFileSystems = lib.filterAttrs (_name: utils.fsNeededForBoot) overlayFileSystems;
-      userspaceFileSystems = lib.filterAttrs (_name: fs: (!utils.fsNeededForBoot fs)) overlayFileSystems;
     in
     {
 
@@ -140,7 +137,7 @@ in
         config.fileSystems);
 
       boot.initrd.systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService initrdFileSystems);
-      systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService userspaceFileSystems);
+      systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService overlayFileSystems);
 
     };
 
```
