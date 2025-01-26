From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Sun, 26 Jan 2025 17:13:45 +0000
Message-ID: <363124.c2614511760@nixpkgs.nixlore.dev>
In-Reply-To: <363124@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#issuecomment-2614511760
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the upgrade to GCC 14 (#356812) the package no longer compiles
```
qsp/objects.c: In function 'qspClearObjectsWithNotify':
qsp/objects.c:68:29: error: passing argument 1 of 'qspFreeStrs' from incompatible pointer type [-Wincompatible-pointer-types]
   68 |                 qspFreeStrs(objs, oldCount);
      |                             ^~~~
      |                             |
      |                             QSP_CHAR ** {aka short unsigned int **}
In file included from qsp/objects.c:22:
qsp/text.h:57:26: note: expected 'void **' but argument is of type 'QSP_CHAR **' {aka 'short unsigned int **'}
   57 |         void qspFreeStrs(void **, int);
      |                          ^~~~~~~
```
