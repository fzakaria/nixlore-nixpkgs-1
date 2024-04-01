From: "cgmb" <cgmb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 01 Apr 2024 19:23:07 +0000
Message-ID: <298388.c2030402983@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2030402983
X-GitHub-Login: cgmb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 7\. Do these changes cover all of ROCm?
> 
> To the best of my knowledge, yes.

There are some dynamic checks in rocprim (at least in 5.5 and later). I added [a patch](https://salsa.debian.org/rocm-team/rocprim/-/blob/debian/5.7.1-2/debian/patches/arch-conversion-macro.patch) to allow users to opt-in at compile time to treating gfx1031 through gfx1036 as gfx1030; and gfx902, gfx909, and gfx90c as gfx900.

> ROCm only runs on GPUs they do verification on, and personally I think it makes sense for nixpkgs to merge something like this and distribute a version of ROCm which supports a wider range of devices.

FWIW, I've acquired a wide range of test hardware for Debian. It's not all available on our CI yet, but we run quite a lot of tests on GPUs that are not officially supported upstream.

Debian ROCm CI: https://ci.rocm.debian.net/
Experimental CI (for new architectures): https://ci-test.rocm.debian.net/
