From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update my system due to a weird bug with `systemd-boot-builder.py`
Date: Wed, 29 May 2024 08:44:50 +0000
Message-ID: <315547.c2136873421@nixpkgs.nixlore.dev>
In-Reply-To: <315547@nixpkgs.nixlore.dev>
References: <315547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315547#issuecomment-2136873421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the advice @r-vdp . What kind of memory test would you recommend?

What makes me suspicious of the script is the fact that I don't experience this `SIGSEGV` when I run the same command from the command line, and this is consistent. Also the fact that `nix-daemon.service` fails with `SIGSEGV` as well, but doesn't fail when I run `nix-daemon` manually in a terminal, also makes me suspicious of Nixpkgs, because Nixpkgs sets up `nix-daemon.service`.

Here is my coredump backtrace:
```
           PID: 4428 (nix-daemon)
           UID: 0 (root)
           GID: 0 (root)
        Signal: 11 (SEGV)
     Timestamp: Wed 2024-05-29 11:02:09 IDT (39min ago)
  Command Line: nix-daemon --daemon
    Executable: /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/bin/nix
 Control Group: /system.slice/nix-daemon.service
          Unit: nix-daemon.service
         Slice: system.slice
       Boot ID: 0cf3efc732764fc9be85d6572e5fbce4
    Machine ID: 5a812194a9504edfb6ce55ca91cee52f
      Hostname: ZENIX
       Storage: /var/lib/systemd/coredump/core.nix-daemon.0.0cf3efc732764fc9be85d6572e5fbce4.4428.1716969729000000.zst (present)
  Size on Disk: 459.1K
       Message: Process 4428 (nix-daemon) of user 0 dumped core.

                Module libattr.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libunistring.so.5 without build-id.
                Module libxml2.so.2 without build-id.
                Module libbz2.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libacl.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libaws-c-common.so.1 without build-id.
                Module libaws-checksums.so.1.0.0 without build-id.
                Module libaws-c-sdkutils.so.1.0.0 without build-id.
                Module libaws-c-cal.so.1.0.0 without build-id.
                Module libaws-c-compression.so.1.0.0 without build-id.
                Module libs2n.so.1 without build-id.
                Module libaws-c-io.so.1.0.0 without build-id.
                Module libaws-c-http.so.1.0.0 without build-id.
                Module libaws-c-auth.so.1.0.0 without build-id.
                Module libaws-c-s3.so.0unstable without build-id.
                Module libaws-c-event-stream.so.1.0.0 without build-id.
                Module libaws-c-mqtt.so.1.0.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libz.so.1 without build-id.
                Module libcpuid.so.16 without build-id.
                Module libarchive.so.13 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libseccomp.so.2 without build-id.
                Module libaws-crt-cpp.so without build-id.
                Module libaws-cpp-sdk-core.so without build-id.
                Module libaws-cpp-sdk-s3.so without build-id.
                Module libaws-cpp-sdk-transfer.so without build-id.
                Module libboost_context.so.1.81.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module liblowdown.so.1 without build-id.
                Module libeditline.so.1 without build-id.
                Stack trace of thread 4428:
                #0  0x000071a995f57714 _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1ERKS4_ (libnixutil.so + 0x4e714)
                #1  0x000071a995fb5256 _ZN3nix9getMaxCPUEv (libnixutil.so + 0xac256)
                #2  0x000071a99616e7fd _ZN3nix8Settings15getDefaultCoresEv (libnixstore.so + 0x16e7fd)
                #3  0x000071a996172782 _ZN3nix8SettingsC2Ev (libnixstore.so + 0x172782)
                #4  0x000071a9960bf1b8 _sub_I_65535_0.0 (libnixstore.so + 0xbf1b8)
                #5  0x000071a99682308e call_init (ld-linux-x86-64.so.2 + 0x508e)
                #6  0x000071a99682317c _dl_init (ld-linux-x86-64.so.2 + 0x517c)
                #7  0x000071a996839c30 _dl_start_user (ld-linux-x86-64.so.2 + 0x1bc30)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 14.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/bin/nix...
(No debugging symbols found in /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/bin/nix)
[New LWP 4428]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libthread_db.so.1".
Core was generated by `nix-daemon --daemon'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x000071a995f57714 in std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) ()
   from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/lib/libnixutil.so
(gdb) bt
#0  0x000071a995f57714 in std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) ()
   from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/lib/libnixutil.so
#1  0x000071a995fb5256 in nix::getMaxCPU() () from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/lib/libnixutil.so
#2  0x000071a99616e7fd in nix::Settings::getDefaultCores() () from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/lib/libnixstore.so
#3  0x000071a996172782 in nix::Settings::Settings() () from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/lib/libnixstore.so
#4  0x000071a9960bf1b8 in _sub_I_65535_0.0 () from /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/lib/libnixstore.so
#5  0x000071a99682308e in call_init () from /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#6  0x000071a99682317c in _dl_init () from /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#7  0x000071a996839c30 in _dl_start_user () from /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#8  0x0000000000000002 in ?? ()
#9  0x00007ffd18f109fb in ?? ()
#10 0x00007ffd18f10a06 in ?? ()
#11 0x0000000000000000 in ?? ()
```
