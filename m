From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Thu, 26 Sep 2024 08:07:07 +0000
Message-ID: <305146.c2376227858@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2376227858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we remove stuff, it should be done in order of version and 12 is currently the oldest one.

I see no reason why holes between versions can't be a thing in multi-version packages. In the ffmpeg package, we had ffmpeg 4, 5, 6 and 7 a little while ago. The first removed version was 5 and the next one will be 6 because 4 is still used by some legacy and proprietary packages that cannot easily be upgraded to 7.

The fact that LLVM 12 uses different repo structure makes it annoying though and is a much better reason for removing it. Perhaps an exception could be made for LLVM 12 specifically to keep a copy of the legacy expression with the intention that it'll be removed once the dependant GHC versions are gone/deprecated. Obviously any future refactors or improvement would not be ported to the legacy expression but that should be fine for GHC's use-case.
