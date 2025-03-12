From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Wed, 12 Mar 2025 11:20:31 +0000
Message-ID: <385549.c2717535386@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2717535386
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, let's give it a shot and see if anyone objects.

The relevant change now looks like this:

```
    (lib.optionalString stdenv.hostPlatform.isx86_64 (
      if avx512Support then "-DBUILD_ARCH=x86-64-v4" else "-DBUILD_ARCH=x86-64-v3"
    ))
```

I'm avoiding messing with non-x86 platforms because I'm not sure how they'd be affected.  I think dropping down to AVX2 is fine here because [every desktop processor after 2015](https://en.wikipedia.org/wiki/Advanced_Vector_Extensions#CPUs_with_AVX2) should support it.
