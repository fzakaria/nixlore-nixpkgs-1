From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Sat, 28 Dec 2024 03:46:15 +0000
Message-ID: <367594.c2564159156@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564159156
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the ` FFLAGS="-ff2c -fno-second-underscore"` seem to have something to do with making it not-segfault I think with accelerate. and `EXAMPLES=on` gets more tests however still fails 2 tests.
> 
> ```
>          83 - issue401_tst (Failed)
>          84 - issue215_tst (Failed)
>```

ok. so those tests fail on all platforms when `EIGEN=ON` which is what their test runners use but we don't set but i think we might've wanted to set as that uses the eigen library which is in the build inputs. `-ff2c` is required for `Accelerate` to not crash.  So when `FFLAGS=-ff2c` and `EIGEN=OFF` (the default) the tests all pass with Accelerate. So that's good.

I suppose now to figure out why when `EIGEN=ON` the above tests fail on all platforms (linux & darwin)

[edit] tho https://gcc.gnu.org/onlinedocs/gfortran/Code-Gen-Options.html `-ff2c' implies '-fsecond-underscore' and with accelerate it seems to compile and run tests fine if  `-fno-second-underscore` is used or not.
