From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 12 Jul 2025 18:05:59 +0000
Message-ID: <388463.c3065925863@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3065925863
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no reply on the mailing list unfortunately

just now I tried the following patch for Pigeonhole - it hardcodes the permission mode in the `mkdir_parents()` call (which is the function in Dovecot's source that actually calls `umask` & `mkdir`, see strace in my previous comment) - and it just worked...
```diff
diff --git a/src/lib-sieve/sieve-storage.c b/src/lib-sieve/sieve-storage.c
index e68fe39f..67cb67c3 100644
--- a/src/lib-sieve/sieve-storage.c
+++ b/src/lib-sieve/sieve-storage.c
@@ -860,6 +860,9 @@ int sieve_storage_setup_bin_path(struct sieve_storage *storage, mode_t mode)
        const char *bin_path = storage->bin_path;
        struct stat st;

+       mode_t dir_mode;
+       dir_mode = 0700;
+
        if (bin_path == NULL) {
                sieve_storage_set_critical(
                        storage, "script_bin_path not configured for storage");
@@ -885,8 +888,8 @@ int sieve_storage_setup_bin_path(struct sieve_storage *storage, mode_t mode)
                return -1;
        }

-       if (mkdir_parents(bin_path, mode) == 0) {
+       if (mkdir_parents(bin_path, dir_mode) == 0) {
                e_debug(storage->event,
                        "Created directory for binaries: %s", bin_path);
                return 1;
        }
```
```
[jasper@Flugel:/run/dovecot2/sieve]$ ls -lah
total 0
drwxr-xrwx  3 root     root      60 Jul 11 12:56 .
drwxr-xr-x 10 root     root     780 Jul 10 22:32 ..
dr-xr-xr-x  2 dovemail dovemail  40 Jul 11 12:56 jasper

[jasper@Flugel:/run/dovecot2/sieve]$ ls -lah jasper/
total 0
dr-xr-xr-x 2 dovemail dovemail 40 Jul 11 12:56 .
drwxr-xrwx 3 root     root     60 Jul 11 12:56 ..

[jasper@Flugel:/run/dovecot2/sieve]$ sudo rmdir jasper/

<update host>

[jasper@Flugel:/run/dovecot2/sieve]$ ls -lah
total 0
drwxr-xrwx  3 root     root      60 Jul 12 19:53 .
drwxr-xr-x 10 root     root     780 Jul 10 22:32 ..
drwx------  2 dovemail dovemail  60 Jul 12 19:53 jasper

[jasper@Flugel:/run/dovecot2/sieve]$ sudo ls -lah jasper/
total 4.0K
drwx------ 2 dovemail dovemail  60 Jul 12 19:53 .
drwxr-xrwx 3 root     root      60 Jul 12 19:53 ..
-r--r--r-- 1 dovemail dovemail 767 Jul 12 19:53 84lkfddk8d88ib7zh3zh6hmy5lrvn54x-after.svbin
```
I'm trying to figure out where the `0555` seen in the strace comes from, but I haven't found anything so far
