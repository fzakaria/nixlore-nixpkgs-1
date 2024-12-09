From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-12-04
Date: Mon, 09 Dec 2024 15:17:43 +0000
Message-ID: <361878.c2528309670@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878#issuecomment-2528309670
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cvs broke which is a fetcher dependency and of e.g. `nix-prefetch-scripts`:

```
gcc -DHAVE_CONFIG_H -I. -I. -I..   -Ino/include  -g -O2 -c sighandle.c
sighandle.c:44:7: error: conflicting types for 'calloc'; have 'char *(unsigned int,  unsigned int)'
   44 | char *calloc(unsigned nelem, unsigned size);
      |       ^~~~~~
In file included from system.h:39,
                 from sighandle.c:34:
/nix/store/glq602m203vqdp8kh79f8vzhsk1ny9vy-glibc-2.40-36-dev/include/stdlib.h:675:14: note: previous declaration of 'calloc' with type 'void *(long unsigned int,  long unsigned int)'
  675 | extern void *calloc (size_t __nmemb, size_t __size)
      |              ^~~~~~
sighandle.c:45:7: error: conflicting types for 'malloc'; have 'char *(unsigned int)'
   45 | char *malloc(unsigned size);
      |       ^~~~~~
/nix/store/glq602m203vqdp8kh79f8vzhsk1ny9vy-glibc-2.40-36-dev/include/stdlib.h:672:14: note: previous declaration of 'malloc' with type 'void *(long unsigned int)'
  672 | extern void *malloc (size_t __size) __THROW __attribute_malloc__
      |              ^~~~~~
```
