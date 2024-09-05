From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.V8
Date: Thu, 05 Sep 2024 22:53:08 +0000
Message-ID: <339861.c2332814928@nixpkgs.nixlore.dev>
In-Reply-To: <339861@nixpkgs.nixlore.dev>
References: <339861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339861#issuecomment-2332814928
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with the libv8 build, the library is empty:
```
❯ nm /nix/store/sl8zwksqc08asblhr5r36dlhzy6brmpk-nodejs-20.16.0-libv8/lib/libv8.a

❯ stat /nix/store/sl8zwksqc08asblhr5r36dlhzy6brmpk-nodejs-20.16.0-libv8/lib/libv8.a
  File: /nix/store/sl8zwksqc08asblhr5r36dlhzy6brmpk-nodejs-20.16.0-libv8/lib/libv8.a
  Size: 8               Blocks: 1          IO Block: 512    regular file
Device: 259,2   Inode: 273319414   Links: 1
Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2024-09-06 08:36:02.609609321 +1000
Modify: 1970-01-01 10:00:01.000000000 +1000
Change: 2024-09-02 10:23:27.078380614 +1000
 Birth: 2024-09-02 10:23:27.077380599 +1000

❯ cat !$
cat /nix/store/sl8zwksqc08asblhr5r36dlhzy6brmpk-nodejs-20.16.0-libv8/lib/libv8.a
!<arch>

❯
```
Ping @aduh95.
