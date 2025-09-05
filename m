From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Fri, 05 Sep 2025 17:40:42 +0000
Message-ID: <403235.c3259245691@nixpkgs.nixlore.dev>
In-Reply-To: <403235@nixpkgs.nixlore.dev>
References: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235#issuecomment-3259245691
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have gotten past that with `--option sandbox relaxed` (or something else changed as I'm not seeing the libuv failure anymore) but now failing on rsync, which seems odd. Also due to tests.

Unclear what's going on, this might just be a separate issue. 

```
$ darwin-rebuild build --flake . --option sandbox relaxed
building the system configuration...
error: builder for '/nix/store/1c3dc5vk6xbk2hxpz8d9xsijv8v0z19i-rsync-3.4.1.drv' failed with exit code 2;
       last 25 log lines:
       > ls: cannot access '/sbin': Operation not permitted
       > ls: cannot access '/Library': Operation not permitted
       > ls: cannot access '/Users': Operation not permitted
       > ls: cannot access '/Applications': Operation not permitted
       > ls: cannot access '/opt': Operation not permitted
       > ls: cannot access '/Volumes': Operation not permitted
       > ls: cannot access '/run': Operation not permitted
       > ls: cannot access '/cores': Operation not permitted
       > ----- ssh-basic log ends
       > FAIL    ssh-basic
       > PASS    symlink-ignore
       > PASS    trimslash
       > PASS    unsafe-byname
       > PASS    unsafe-links
       > PASS    wildmatch
       > SKIP    xattrs-hlink (Unable to set an xattr)
       > SKIP    xattrs (Unable to set an xattr)
       > ------------------------------------------------------------
       > ----- overall results:
       >       22 passed
       >       13 failed
       >       11 skipped
       > ------------------------------------------------------------
       > overall result is 13
       > make: *** [Makefile:315: check] Error 13
       For full logs, run:
         nix log /nix/store/1c3dc5vk6xbk2hxpz8d9xsijv8v0z19i-rsync-3.4.1.drv
```
