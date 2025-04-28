From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tla: add patch for gcc14
Date: Mon, 28 Apr 2025 23:08:25 +0000
Message-ID: <402303.c2836974262@nixpkgs.nixlore.dev>
In-Reply-To: <402303@nixpkgs.nixlore.dev>
References: <402303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402303#issuecomment-2836974262
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation builds successfully, but in the logs i can see this:
```
make[2]: Entering directory '/build/tla-1.3.5/+build/hackerlab/machine'
/bin/sh /build/tla-1.3.5/src/hackerlab/machine/endian.sh cc
endian-test.c:2:1: error: return type defaults to 'int' [-Wimplicit-int]
    2 | main()
      | ^~~~
endian-test.c: In function 'main':
endian-test.c:6:3: error: implicit declaration of function 'exit' [-Wimplicit-function-declaration]
    6 |   exit (*(unsigned char *)&x);
      |   ^~~~
endian-test.c:1:1: note: include '<stdlib.h>' or provide a declaration of 'exit'
  +++ |+#include <stdlib.h>
    1 | 
endian-test.c:6:3: warning: incompatible implicit declaration of built-in function 'exit' [-Wbuiltin-declaration-mismatch]
    6 |   exit (*(unsigned char *)&x);
      |   ^~~~
endian-test.c:6:3: note: include '<stdlib.h>' or provide a declaration of 'exit'
/build/tla-1.3.5/src/hackerlab/machine/endian.sh: line 40: ./endian-test: not found
```
Any idea?
