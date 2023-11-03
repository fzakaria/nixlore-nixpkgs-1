From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 3.3.3 -> 3.4.0
Date: Fri, 03 Nov 2023 12:50:56 +0000
Message-ID: <265222.c1792384976@nixpkgs.nixlore.dev>
In-Reply-To: <265222@nixpkgs.nixlore.dev>
References: <265222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265222#issuecomment-1792384976
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting some fun errors, not sure what to do about them. It started once and got
```
Unable to load the "mod-opus" module.

Error: Inappropriate ioctl for device
```
 on exit it sigaborts every time:
```
Thread 1 "..audacity-wrap" received signal SIGABRT, Aborted.
0x00007ffff51c4d7c in __pthread_kill_implementation ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
(gdb) bt
#0  0x00007ffff51c4d7c in __pthread_kill_implementation ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#1  0x00007ffff51759c6 in raise ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#2  0x00007ffff515e8fa in abort ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#3  0x00007ffff515f767 in __libc_message.cold ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#4  0x00007ffff51cea45 in malloc_printerr ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#5  0x00007ffff51d097c in _int_free_merge_chunk ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#6  0x00007ffff51d0c79 in _int_free ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#7  0x00007ffff51d3323 in free ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#8  0x00000000008bee03 in AudacityFileConfig::~AudacityFileConfig() ()
#9  0x00000000008bee29 in AudacityFileConfig::~AudacityFileConfig() ()
#10 0x00000000008bd8c1 in std::shared_ptr<wxConfigBase>::~shared_ptr() ()
#11 0x00007ffff5177fa5 in __run_exit_handlers ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#12 0x00007ffff51780de in exit ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#13 0x00007ffff515ffd5 in __libc_start_call_main ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#14 0x00007ffff5160089 in __libc_start_main_impl ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#15 0x000000000088fc45 in _start ()
```
and now it's also failing on startup with:
```
An unrecoverable error has occurred during startup
```
and the same backtrace :shrug:
