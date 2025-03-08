From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.30.52 -> 2.32.52
Date: Sat, 08 Mar 2025 00:26:42 +0000
Message-ID: <386759.c2707779101@nixpkgs.nixlore.dev>
In-Reply-To: <386759@nixpkgs.nixlore.dev>
References: <386759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386759#issuecomment-2707779101
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps [this bit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sd/sdl3/package.nix#L76) in the SDL3 package is relevant?

This seems unrelated, it's about tests timing out, this one is just failing.

> `testtimer` test is failing on `x86_64-darwin`

I was able to reproduce it using GitHub Actions:

```
error: builder for '/nix/store/j6rlvy0w57g1szbd2qys27h5r759gnkm-sdl2-compat-2.32.52.drv' failed with exit code 1;
       last 25 log lines:
       >       Start 10: testthread
       >  7/13 Test  #9: testqsort ........................   Passed    0.08 sec
       >       Start 11: testtimer
       >  8/13 Test #11: testtimer ........................***Failed    0.67 sec
       > 2025-03-07 23:56:56.858 testtimer[14049:46568] Sanity-checking GetTicks
       > 2025-03-07 23:56:57.509 testtimer[14049:46568] ERROR: testtimer.c: Delta time erratic at iter 83. Delay 1ms = 198 ms in ticks, 198 ms in ticks64
       >
```

Looking at the failing test's code, it just sleeps for 1ms and checks that less than 100ms passed after wake up. Given that OSs give no guarantee about the sleep duration it's entirely possible that this test fails for no reason. The GitHub actions machines are likely under a heavy load, being shared among GitHub users, so it's reasonable that the OS will give low priority to the tests thus making the sleeps take too long. Unless someone can reproduce it on their own machine under a normal load I would ignore it.
