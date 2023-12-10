From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 10 Dec 2023 05:59:00 +0000
Message-ID: <273280.c1848868254@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848868254
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the code involved is this:

https://github.com/miurahr/sane-backends/blob/9fc683d8837f176db761b0aaf2a9140feec8febf/sanei/sanei_access.c#L131-L136

```c
static void
create_lock_filename( char *fn, const char *devname )
{
	char *p;

	strcpy( fn, STRINGIFY(PATH_SANE_LOCK_DIR)"/LCK.." );
```

https://github.com/miurahr/sane-backends/blob/9fc683d8837f176db761b0aaf2a9140feec8febf/include/sane/sanei_access.h#L67-L84

```c
/** Set a lock.
 *
 * The function tries to open/create exclusively a lock file in 
 * $PATH_SANE_LOCK_DIR.
 * If the file could be created successfully, the function fills in the
 * process ID.
 * The complete filename of the lockfile is created as follows:
 * $PATH_SANE_LOCK_DIR/LCK..&lt;devicename&gt;
 * If the lock could not be set, the function tries it until the timeout
 * period has been elapsed.
 *
 * @param devicename - unique part of the lockfile name
 * @param timeout    - time in seconds to try to set a lock
 * @return  
 * - SANE_STATUS_GOOD          - if the lock has been successfully set
 * - SANE_STATUS_ACCESS_DENIED - the lock could not set
 */
extern SANE_Status sanei_access_lock( const char * devicename, SANE_Word timeout );
```


```
$ strings /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/lib/sane/libsane-plustek.so | grep /var/lock
/nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/1/var/lock/LCK..
```

Looks like the packaging overrode the `/var/lock/LCK..` string, putting the nix output store path prefix in front; that seems wrong.
