From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 3.5 -> 3.6
Date: Sun, 11 Aug 2024 19:57:48 +0000
Message-ID: <320216.c2282871828@nixpkgs.nixlore.dev>
In-Reply-To: <320216@nixpkgs.nixlore.dev>
References: <320216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320216#issuecomment-2282871828
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/nix-build-x265-3.6.drv-0/x265_3.6/source/test/testharness.h:78:24: error: static declaration of '__rdtsc' follows non-static declaration
static inline uint32_t __rdtsc(void)
                       ^
/tmp/nix-build-x265-3.6.drv-0/x265_3.6/source/test/testharness.h:78:24: note: '__rdtsc' is a builtin with type 2
```

Possibly an effect of https://bitbucket.org/multicoreware/x265_git/commits/0983cffc501e5279e7d9e9b2241b506cb332efcb : `source/test/testharness.h` brought `__rdtsc()` in for 

I'll have a closer look.
