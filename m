From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.*.ghcWithPackages: broken on macOS
Date: Tue, 10 Jun 2025 07:47:18 +0000
Message-ID: <415436.c2958025044@nixpkgs.nixlore.dev>
In-Reply-To: <415436@nixpkgs.nixlore.dev>
References: <415436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415436#issuecomment-2958025044
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to summarize our findings across various issues, so far:
- In #411741 @KireinaHoro fixed a problem with lib dirs not containing any `*.dylib` files. Those would fail the glob. The find handles that better.
- This change causes other failures, when `${pkgroot}` is not replaced as reported in this issue and the two PRs.
- In https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953995447, I noted that this seems to affect boot libs only.
- The change in #414242, to check existence of lib dirs before symlinking, seems to work: It does, because the boot libs are handled separately before.
- This special handling of boot libs was introduced in #224542, which notably also [mentions](https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1611693218) that this is not the right fix to do. Note: The correct fix [proposed](https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1528801617) by @sternenseemann included some handling of `pkgroot`!
-  In https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953978498, @KireinaHoro suggests to handle `${pkgroot}` properly.
- In https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2954056352, @endgame and @janvogt question whether we need the symlink handling at all. I *think* what was missing in those tests: The bootLib special handling introduced in #224542 was still happening. Removing that, might lead to different results.
- In #415434, @9999years suggests a much more principled approach to this problem, using `ghc-pkg` to do the `pkgroot` replacement, thus getting rid of the special bootLib handling.

> Maybe we should first revert the original change until we can figure out what is going on.

I'd say let's not revert. Given that the correct fix was not implemented originally because of lack of darwin machines to test we should take the chance right now: We currently have the attention of quite a few darwin users, so let's fix this properly for good and have everyone involved test it with their cases.

Here's what I think we should do:
- Review and finish #415434 - handling `pkgroot` correctly, seems like the right approach.
- Test it with https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1495270213
- Test it with https://github.com/NixOS/nixpkgs/issues/415436#issue-3131650923
- Test it with https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2954056352
- Test it with something to reproduce https://github.com/NixOS/nixpkgs/pull/411741#issue-3097507409
- Test it with https://github.com/NixOS/nixpkgs/pull/411741#issuecomment-2943839666
