From: "N-Parsons" <N-Parsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goserver: 4.1.0.3 -> 4.1.0.5
Date: Tue, 01 Jul 2025 07:27:22 +0000
Message-ID: <418311.c3022276849@nixpkgs.nixlore.dev>
In-Reply-To: <418311@nixpkgs.nixlore.dev>
References: <418311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418311#issuecomment-3022276849
X-GitHub-Login: N-Parsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR builds, but it doesn't work.

Errors received via X2Go Client indicate that the paths are broken - they are all nested inside x2goserver-4.1.0.5.

For example, it's using `/nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11` instead of `/nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11`.

```
Connection failed. /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/bin/.x2gopath-wrapped: line 52: library path: invalid variable name WARNING: X2Go Server was originally installed into /, but seems to have been re-rooted to /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5. There is potential for breakage. /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/bin/.x2gostartagent-wrapped: line 24: WARNING: determined X2Go nx-X11 path (/nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11) does not exist. Such a setup will likely not work correctly. /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/lib/x2go/x2gosyslog: No such file or directory /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/bin/.x2gostartagent-wrapped: line 26: WARNING: determined X2Go nx-X11 path (/nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11) does not exist. Such a setup will likely not work correctly. /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/lib/x2go/x2gogetrandomport: No such file or directory /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/bin/.x2gostartagent-wrapped: line 28: WARNING: determined X2Go nx-X11 path (/nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/X11) does not exist. Such a setup will likely not work correctly. /nix/store/322yxfm52cylb3czwfg8j2x04d5jmgba-x2goserver-4.1.0.5/lib/x2go/x2gosyslog: No such file or directory Unable to get (pseudo-)randomized starting port value. 
```
