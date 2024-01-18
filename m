From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Thu, 18 Jan 2024 22:20:24 +0000
Message-ID: <281858.c1899312154@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899312154
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one debug these tests?

I resorted now to just delete the `wait_until_succeeds()` line that's hanging, and all lines below, so that I can use the [interactive test driver](https://nixos.org/manual/nixos/stable/#sec-running-nixos-tests-interactively) to `monA.shell_interact()` and run `ceph status` inside.

It gives:

```
    health: HEALTH_WARN
            Module 'restful' has failed dependency: PyO3 modules may only be initialized once per interpreter process
```

So indeed the `PyO3` exceptions mentioned above make the test hang.
