From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [24.05] vm-tools broken on 6.6
Date: Tue, 12 Nov 2024 07:41:38 +0000
Message-ID: <355369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355369
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

#354567 upgraded a Linux kernel patch version in 09b8649516d8d66ffd6efa425901807a22709d0a, which broke linux-tools on 6.6:

```
Nov 12 09:02:56 fwminex deployerbot-start[1092534]: error: builder for '/nix/store/jnyj3aayfcz7mjlq8b2959iz0f184rn2-mm-tools-6.6.60.drv' failed with exit code 2;
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        last 10 log lines:
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        > page-types.c:424:49: error: expected ';' before 'if'
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >   424 |                 printf("@%" PRIu64 "\t", cgroup)
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >       |                                                 ^
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >       |                                                 ;
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >   425 |         if (opt_list_mapcnt)
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >       |         ~~
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        > page-types.c:417:65: warning: unused parameter 'mapcnt' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter8;;]
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >   417 |                       uint64_t flags, uint64_t cgroup, uint64_t mapcnt)
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        >       |                                                        ~~~~~~~~~^~~~~~
Nov 12 09:02:56 fwminex deployerbot-start[1092534]:        > make: *** [Makefile:22: page-types] Error 1
```

If I revert this commit, it works again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355369
