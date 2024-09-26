From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Thu, 26 Sep 2024 15:45:43 +0000
Message-ID: <305146.c2377335797@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2377335797
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no reason why holes between versions can't be a thing in multi-version packages.

More of a preference. Imo, easier to say something like 15 - 19 versus listing a bunch of ranges. It probably might make it a bit more manageable and less chaotic to remove in order when we have things using the version check guards.

> Perhaps an exception could be made for LLVM 12 specifically to keep a copy of the legacy expression with the intention that it'll be removed once the dependant GHC versions are gone/deprecated.

From what I've heard, it sounds like we could just remove LLVM from GHC. That's what Gentoo does and they seem to be doing fine with it. I also heard they've only got 3 versions, I'm not sure why we need 8. We've also got 31 total consumers between LLVM 12, 13, 14, & 15 based on the result from this command: `grep -r -E "llvmPackages_1(2|3|4|5)" pkgs | cut -f1 -d ':' | sort -u | wc -l`. Expanding that to include 16 brings it up to 41. And bringing that up to 17 brings it up to 44. LLVM 18 only adds 2. It seems most of our consumers are packages which are using older LLVM versions and I wonder if that's because of some sort of tech debt or what. Looking at the 10 packages which do reference LLVM 12, they haven't been touched in at least a year for the LLVM related lines.

I asked about a version support policy on LLVM's Discord server:
> There are two releases a year, or one every six months, and we only really support the latest release; e.g. right now, Clang 19 just released, so we don’t do fixes for 18 anymore, only 19. So I guess the answer to your second question is six months

Probably good to keep this in mind. Obviously, it would be a lot of work to keep around only a few versions. However, it sounds like pretty much anything before 17 isn't really worth using. Based on this, I think we shouldn't just remove 12 but anything before 17 or at least up to 15.
