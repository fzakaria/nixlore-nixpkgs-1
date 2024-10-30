From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Wed, 30 Oct 2024 01:15:31 +0000
Message-ID: <351429.c2445613453@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2445613453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per an unrelated conversation I had with vcunat earlier, `hydraPlatforms = [ ];` doesn’t stop builds on Hydra, it only prevents them from being created as their own jobs; if any other automatically‐created job for a package depends on the insecure package, it would trigger a build. It’s a weak mechanism that only really works for leaf packages. (It would also get in the way if, say, someone wanted to build and cache insecure packages on their own Hydra instance, as I suggested would be a good alternative.)

The previous PR seems to have related to OpenSSL 1.1, which was going EOL in the middle of a release cycle and was handled more precisely through the existing exception mechanism in https://github.com/NixOS/nixpkgs/pull/233024 that we are currently also using for libolm. Thankfully there are no longer large swathes of the ecosystem stuck on that version.

`resholve` is in fact marked vulnerable and specifically cautions about the risks of exposing untrusted files to the unmaintained CPython 2.7 interpreter. We permit it specifically for Nix builds only as a stop‐gap measure until the C++‐transpiled Oils codebase provides the necessary APIs. That exception won’t live forever (and I’m not in love with it – I think CPython 2.7 should be removed entirely, which is why I’ve put some preliminary work into seeing if `resholve` can migrate off earlier).

I think I’ve already said all I have to say about the rest, and agree with the security team members who have commented here since.
