From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: failed to install network library
Date: Fri, 28 Mar 2025 01:12:22 +0000
Message-ID: <391622.c2759924576@nixpkgs.nixlore.dev>
In-Reply-To: <391622@nixpkgs.nixlore.dev>
References: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622#issuecomment-2759924576
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to install the library, but when I try to log in the program crashes. The backtrace goes into libbambu_networking.so and then stops being of much use, but here is what I have:
```
#0  __pthread_kill_implementation (threadid=<optimized out>, signo=signo@entry=6, no_tid=no_tid@entry=0) at pthread_kill.c:44
#1  0x00007f06096c11d3 in __pthread_kill_internal (threadid=<optimized out>, signo=6) at pthread_kill.c:78
#2  0x00007f0609668e86 in __GI_raise (sig=sig@entry=6) at ../sysdeps/posix/raise.c:26
#3  0x00007f060965093a in __GI_abort () at abort.c:79
#4  0x00007f060965178d in __libc_message_impl (fmt=fmt@entry=0x7f06097e32f1 "%s\n") at ../sysdeps/posix/libc_fatal.c:134
#5  0x00007f06096cb967 in malloc_printerr (str=str@entry=0x7f06097e109c "free(): invalid pointer") at malloc.c:5772
#6  0x00007f06096cdd04 in _int_free (av=0x7f060981fac0 <main_arena>, p=<optimized out>, have_lock=have_lock@entry=0) at malloc.c:4507
#7  0x00007f06096d0613 in __GI___libc_free (mem=<optimized out>) at malloc.c:3398
#8  0x00000000012f086a in std::locale::_Impl::~_Impl() ()
#9  0x00007f0609488fd6 in std::locale::~locale() () from /nix/store/6kbrc4ca98srlfpgyaayl2q9zpg1gys6-gcc-14-20241116-lib/lib/libstdc++.so.6
#10 0x00007f05f4b7d17e in ?? () from /home/msl/.config/BambuStudio/plugins/libbambu_networking.so
#11 0x000000000000003c in ?? ()
#12 0x000000000000003c in ?? ()
#13 0x00007ffcb4aa4c80 in ?? ()
#14 0x00007ffcb4aa4be0 in ?? ()
#15 0x0000000002e596b0 in construction vtable for std::basic_ostream<char, std::char_traits<char> >-in-std::basic_ofstream<char, std::char_traits<char> > ()
#16 0x0000000002e59688 in construction vtable for std::basic_ostream<char, std::char_traits<char> >-in-std::basic_ofstream<char, std::char_traits<char> > ()
#17 0x00007ffcb4aa4d08 in ?? ()
#18 0x000000004cadf080 in ?? ()
#19 0x0000000041ef2c50 in ?? ()
#20 0x0000000041ef2c40 in ?? ()
#21 0x0000000000000040 in ?? ()
#22 0x00007f0500000000 in ?? ()
#23 0x0000000000000000 in ?? ()
```
I'm not sure what it has put inside the locale there.
