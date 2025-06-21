From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:15:42 +0000
Message-ID: <413892.c2993551126@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993551126
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the files are what you want, especially if you can have the actual tests, which have `meta.maintainers` on them.
> I guess the reason to use files would be use of CODEOWNERS?

The files are what I want, because I can match them with the changed files in a PR.

Yes, `meta.maintainers` for a test is a good thing, too - but it would require **all** tests to explicitly have maintainers added. Whereas, if I could match the test files with the module files, I would *only* need to keep the maintainers list in the module up2date. All tests would "automatically belong" to the module.

That should make for much better maintainer pings.

(Not really relevant for codeowners, because codeowners define the file<->owner relationship directly)

> It's an attrset argument, so that it can evolve as needed. My intent is for it to be called through reflection, similar to what `callPackage` does, but something that suits the transition we wish.
>
> So yes, changes are possible. My goal here is to establish something that works, and I believe it already works quite well this way.

Yeah, I don't see the problem with extensibility, but with the fact that the indirect way through `nixosTests` *is available at all*. If we were forced to use the other way proposed, aka via direct paths mentioned, everybody would have to do it in a way that works well for the maintainer pings as mentioned above.
