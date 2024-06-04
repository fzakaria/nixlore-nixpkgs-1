From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvdo: build is broken on kernel < 5.17
Date: Tue, 04 Jun 2024 04:13:58 +0000
Message-ID: <317084.c2146564555@nixpkgs.nixlore.dev>
In-Reply-To: <317084@nixpkgs.nixlore.dev>
References: <317084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317084#issuecomment-2146564555
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build . -A linuxPackages_5_15.kvdo
[...]
/build/source/vdo/uds-threads.c: In function 'uds_thread_exit':
/build/source/vdo/uds-threads.c:167:9: error: implicit declaration of function 'kthread_complete_and_exit'; did you mean 'complete_and_exit'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
  167 |         kthread_complete_and_exit(completion, 1);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
      |         complete_and_exit
/build/source/vdo/uds-threads.c:169:1: error: 'noreturn' function does return [-Werror]
  169 | }
      | ^
  CC [M]  /build/source/vdo/vio-write.o
cc1: all warnings being treated as errors
```
