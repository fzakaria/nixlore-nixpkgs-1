From: "dominikpaulus" <dominikpaulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Wed, 07 May 2025 18:51:01 +0000
Message-ID: <375376.c2859883174@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2859883174
X-GitHub-Login: dominikpaulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, I again triggered this on a recent upgrade (NixOS unstable) on my laptop. I took the opportunity to add some printf-Debugging to systemd ([patch](https://pastebin.com/raw/EkPV8HPY) - github file upload is broken for me for some reason) and verified that the statements in my prior comments are correct, specifically, the fstab generators hangs on `canonicalize_mount_path()` on the path pointing to an NFS share, and [this](https://github.com/systemd/systemd/blob/main/src/basic/process-util.c#L1578) is where `-EPROTO` originates from once the child process timeouts.

I applied the following hack to systemd:
```patch
diff --git a/src/fstab-generator/fstab-generator.c b/src/fstab-generator/fstab-generator.c
index 6b7445b201..ef8e5f4719 100644
--- a/src/fstab-generator/fstab-generator.c
+++ b/src/fstab-generator/fstab-generator.c
@@ -982,15 +982,24 @@ static int parse_fstab_one(
                 return 0;
         }
 
-        /* Follow symlinks here; see 5261ba901845c084de5a8fd06500ed09bfb0bd80 which makes sense for
-         * mount units, but causes problems since it historically worked to have symlinks in e.g.
-         * /etc/fstab. So we canonicalize here. Note that we use CHASE_NONEXISTENT to handle the case
-         * where a symlink refers to another mount target; this works assuming the sub-mountpoint
-         * target is the final directory. */
-        r = canonicalize_mount_path(where_original, "where", prefix_sysroot, &where);
-        if (r < 0)
-                return r;
-        where_changed = r > 0;
+        /* Don't run canonicalize_mount_path on network file systems. */
+        if (!STRPTR_IN_SET(fstype, "nfs", "nfs4", "cifs", "smb", "fuse.sshfs")) {
+                /* Follow symlinks here; see 5261ba901845c084de5a8fd06500ed09bfb0bd80 which makes sense for
+                 * mount units, but causes problems since it historically worked to have symlinks in e.g.
+                 * /etc/fstab. So we canonicalize here. Note that we use CHASE_NONEXISTENT to handle the case
+                 * where a symlink refers to another mount target; this works assuming the sub-mountpoint
+                 * target is the final directory. */
+                r = canonicalize_mount_path(where_original, "where", prefix_sysroot, &where);
+                if (r < 0)
+                        return r;
+                where_changed = r > 0;
+        } else {
+                where = strdup(where_original);
+                if (!where) {
+                        return log_oom();
+                }
+                where_changed = 0;
+        }
 
         if (prefix_sysroot && fstab_is_bind(options, fstype)) {
                 /* When in initrd, the source of bind mount needs to be prepended with /sysroot as well. */
```
That one is applied to systemd using:
```
system.replaceDependencies.replacements = [    
  ({                         
    oldDependency = pkgs.systemd;    
    newDependency = pkgs.systemd.overrideAttrs (old: {    
      patches = old.patches ++ [ ./systemd-fixhang.patch ];    
    });                 
  })    
];
```
That one indeed mitigates this bug for me: I've got two flake locks where switching between them causes systemd to freeze without the patch, and works fine with above patch.

The question is how to resolve this more sustainably.

On Matrix, @ElvishJerricco mentioned that he thinks we should change `switch-to-configuration` not to stop/restart network daemons on `s-t-c`, but instead reload them. I think that's correct, though OTOH, I also don't think that systemd should essentially bring down the system if restarted while there's no stable network connection...
