From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Fri, 08 Nov 2024 09:32:08 +0000
Message-ID: <353709.c2464232084@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2464232084
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I did it, was to selectively revert the update commits on my own `nixpkgs` fork:
```
commit 614327d436779e271ad599da3673dd9a2a8df873
Author: Florian Brandes <florian.brandes@posteo.de>
Date:   Wed Nov 6 14:08:02 2024 +0100

    Revert "linux_6_6: 6.6.56 -> 6.6.57"

    This reverts commit 0e4c64ff9cef5800c6a3f4838c66a918ceb61398.

commit 4b7bc628a6d0bba9a94748d0acae013b5ee8dfff
Author: Florian Brandes <florian.brandes@posteo.de>
Date:   Wed Nov 6 14:07:53 2024 +0100

    Revert "linux_6_6: 6.6.57 -> 6.6.58"

    This reverts commit c0b43de177e6cc1ac03f6b6bab64b8f4aecce996.

commit 0fa02103f6b272d5c7c8d1be7bff70c8aa52b1f8
Author: Florian Brandes <florian.brandes@posteo.de>
Date:   Wed Nov 6 14:05:28 2024 +0100

    Revert "linux_6_6: 6.6.58 -> 6.6.59"

    This reverts commit 05b2afe1c8e9b43d05ca9f4b6bf6dba1222bc99a.
```
And of course you can revert your NixOS config to an older generation which worked and wait for the kernel update
