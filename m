From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiscsi: 1.20.0 -> 1.20.3
Date: Fri, 01 Aug 2025 22:44:45 +0000
Message-ID: <405555.c3145939449@nixpkgs.nixlore.dev>
In-Reply-To: <405555@nixpkgs.nixlore.dev>
References: <405555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405555#issuecomment-3145939449
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm planning to submit a patch upstream to fix this, but there's some additional compilation issues:

```
multithreading.c:264:16: error: 'sem_init' is deprecated [-Werror,-Wdeprecated-declarations]
  264 |         return sem_init(sem, 0, value);
      |                ^
/nix/store/dhsiqlyqr4y70maz7dsqfsn5f9k5f8nr-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/semaphore.h:55:42: note: 'sem_init' has been explicitly marked deprecated here
   55 | int sem_init(sem_t *, int, unsigned int) __deprecated;
      |                                          ^
/nix/store/dhsiqlyqr4y70maz7dsqfsn5f9k5f8nr-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:196:40: note: expanded from macro '__deprecated'
  196 | #define __deprecated    __attribute__((__deprecated__))
      |                                        ^
multithreading.c:269:16: error: 'sem_destroy' is deprecated [-Werror,-Wdeprecated-declarations]
  269 |         return sem_destroy(sem);
      |
```

To prevent libiscsi from using these other deprecated functions, it needs to be linked with libdispatch. If anyone has an idea on how that's done, please let me know!
