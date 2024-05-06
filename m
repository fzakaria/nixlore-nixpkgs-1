From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.rocgdb: Ensure build with AMDPGU support, plus various improvements
Date: Mon, 06 May 2024 22:47:15 +0000
Message-ID: <309654.c2097054134@nixpkgs.nixlore.dev>
In-Reply-To: <309654@nixpkgs.nixlore.dev>
References: <309654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309654#issuecomment-2097054134
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.

I would appreciate if someone who is a user of / knows more about `rocgdb` could also review this, but I from my side I am inclined to approve this PR once I understand the changed in license information better.

### build results
Result of `nixpkgs-review pr 309654` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rocmPackages.rocgdb (rocmPackages_6.rocgdb)

### code review

I am not a user of `rocgdb`, so  I cannot really evaluate the merit of these changes, but I am inclined to trust you on that.
The code itself especially together with the docs linked above about dependencies, looks totally fine.

I cannot really tell why rocgdb depends on `mpfr` and `sourceHighlight`, on the other hand those packages seem relatively harmless, so I am unsure if the question is worth asking.

Some due diligence questions that come to mind would be:
Are you aware of any functionality we are losing by not building other components?
What functionality does the AMDGPU target for GDB that gets added here enable?

### About the license information

I see that you have corrected the license for the package to GPLv3+.

> * Those patches also adjust the ROCgdb license to GPLv3+.

 What do you mean by that?

Is the applicable license GPLv3+, because that is how GDB and the extensions by AMD are licensed, and the GPLv2 and BSD3 licenses are irrelevant because they apply to other components that live in the same repo, but are not built and therefore are not part of the build output?
