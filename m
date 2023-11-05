From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc bump causes reproducible buffer overflow in privoxy with minimal socks4 config
Date: Sun, 05 Nov 2023 14:07:52 +0000
Message-ID: <265654.c1793748129@nixpkgs.nixlore.dev>
In-Reply-To: <265654@nixpkgs.nixlore.dev>
References: <265654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265654#issuecomment-1793748129
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently bisecting. My computer is busy compiling glibc, hence definitive results will still take some time. But I'm down to 9 revisions to test (roughly 3 steps).

Pinging @Ma27 because all of those remaining 9 revisions pertain to glibc.

**Update:** Found the commit introducing this bug, it's e86152986c6e6c563ced037c91403318d5a8b447, which bumped glibc from 2.37-39 to 2.38-0.

git bisect log
```
# status: waiting for both good and bad commits
# bad: [5eda4619591bc659942cd03d1bb3b04925bb1435] Merge pull request #265605 from r-ryantm/auto-update/python310Packages.cx-freeze
git bisect bad 5eda4619591bc659942cd03d1bb3b04925bb1435
# status: waiting for good commit(s), bad commit known
# bad: [d80d7d66977956d13ae476b898d6b93532f3636f] Merge pull request #258071 from helsinki-systems/feat/stc-lock
git bisect bad d80d7d66977956d13ae476b898d6b93532f3636f
# status: waiting for good commit(s), bad commit known
# good: [6b20f99fc7b7b7b8f38989537177c4908bfef5e7] Merge pull request #262448 from khaneliman/lazydocker
git bisect good 6b20f99fc7b7b7b8f38989537177c4908bfef5e7
# bad: [8ecf5abf794ab364b739df456bbcec41f7fa95aa] Merge pull request #262388 from drupol/php/build-support/make-validation-non-blocking
git bisect bad 8ecf5abf794ab364b739df456bbcec41f7fa95aa
# bad: [755ef90835c768bdb18aff9f6c96ccbb8667b290] mailmanPackages: pin redis to 4.5.4
git bisect bad 755ef90835c768bdb18aff9f6c96ccbb8667b290
# good: [b0279b8daa17ef145b5442d295b4d920d782b7c0] python3Packages.pycodestyle: 2.10.0 -> 2.11.0
git bisect good b0279b8daa17ef145b5442d295b4d920d782b7c0
# good: [580cb8df0a9308ae89368fb3ebfcffb33b954f12] python311Packages.dirty-equals: run tests in passthru.tests
git bisect good 580cb8df0a9308ae89368fb3ebfcffb33b954f12
# bad: [e107233b2a7c11efc85613d949d341d392d2a500] Merge #257727: gst_all_1.*: 1.22.5 -> 1.22.6
git bisect bad e107233b2a7c11efc85613d949d341d392d2a500
# good: [2707ba5a632ad3727d283925c179ce3defd06561] python311Packages.ppft: add changelog to meta
git bisect good 2707ba5a632ad3727d283925c179ce3defd06561
# good: [bfaeb8bbc6a5553098bab7cb56ef3f1b1709c559] python311Packages.tables: fix test for numexpr 2.8.5
git bisect good bfaeb8bbc6a5553098bab7cb56ef3f1b1709c559
# bad: [f7e03f48514acdcb5491c87afbcaefebc86b6c70] Merge pull request #251878 from NixOS/python-updates
git bisect bad f7e03f48514acdcb5491c87afbcaefebc86b6c70
# bad: [8348b18c096d60e5b5821157f7e8df781330fed4] glibc: 2.38-0 -> 2.38-23
git bisect bad 8348b18c096d60e5b5821157f7e8df781330fed4
# bad: [774a808ec9336326107de4096a07c22ed9c95a8e] kvmtool: fix build w/ glibc-2.38
git bisect bad 774a808ec9336326107de4096a07c22ed9c95a8e
# bad: [d00a220853e808e2fcc9b951628645e779d56db6] direwolf: fix build w/ glibc-2.38
git bisect bad d00a220853e808e2fcc9b951628645e779d56db6
# bad: [e86152986c6e6c563ced037c91403318d5a8b447] glibc: 2.37-39 -> 2.38-0
git bisect bad e86152986c6e6c563ced037c91403318d5a8b447
# first bad commit: [e86152986c6e6c563ced037c91403318d5a8b447] glibc: 2.37-39 -> 2.38-0
```
gdb backtrace
```
(gdb) bt
#0  0x00007ffff77f7d7c in __pthread_kill_implementation ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#1  0x00007ffff77a89c6 in raise () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#2  0x00007ffff77918fa in abort () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#3  0x00007ffff7792767 in __libc_message.cold ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#4  0x00007ffff7886749 in __fortify_fail () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#5  0x00007ffff7886104 in __chk_fail () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#6  0x00007ffff7887b59 in __strlcpy_chk () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#7  0x0000555555579638 in socks4_connect ()
#8  0x000055555557aac4 in forwarded_connect ()
#9  0x00005555555802a2 in chat ()
#10 0x0000555555581905 in serve ()
#11 0x00007ffff77f6084 in start_thread () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#12 0x00007ffff787855c in clone3 () from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
```
