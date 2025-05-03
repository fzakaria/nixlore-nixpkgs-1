From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Iotools: fix werror + add psb_status package
Date: Sat, 03 May 2025 08:45:38 +0000
Message-ID: <401975.c2848524827@nixpkgs.nixlore.dev>
In-Reply-To: <401975@nixpkgs.nixlore.dev>
References: <401975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401975#issuecomment-2848524827
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient fixed the issue + assigned myself :-)

@felixsinger Here's the error (due to warnings treated as errors):
```
gcc -Wall -Werror -D_GNU_SOURCE -DVER_MAJOR=1 -DVER_MINOR=6    -O2 -DNDEBUG   -c -o commands.o commands.c
commands.c: In function 'make_command_links':
commands.c:153:49: error: '__builtin___snprintf_chk' output may be truncated before the last format character []
  153 |         snprintf(link_name, FILENAME_MAX, "%s/%s", path_to_bin, cmd->name);
      |                                                 ^
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/stdio.h:970,
                 from commands.c:19:
In function 'snprintf',
    inlined from 'build_symlink_name' at commands.c:153:2,
    inlined from 'make_command_links' at commands.c:173:16:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output 2 or more bytes (assuming 4097) into a destination of size 4096
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
commands.c: In function 'clean_command_links':
commands.c:153:49: error: '__builtin___snprintf_chk' output may be truncated before the last format character []
  153 |         snprintf(link_name, FILENAME_MAX, "%s/%s", path_to_bin, cmd->name);
      |                                                 ^
In function 'snprintf',
    inlined from 'build_symlink_name' at commands.c:153:2,
    inlined from 'clean_command_links' at commands.c:204:16:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output 2 or more bytes (assuming 4097) into a destination of size 4096
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make: *** [<builtin>: commands.o] Error 1
```
