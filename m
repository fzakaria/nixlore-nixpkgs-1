From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pinocchio: fix strict deps
Date: Mon, 12 Aug 2024 18:41:12 +0000
Message-ID: <334116.c2284679181@nixpkgs.nixlore.dev>
In-Reply-To: <334116@nixpkgs.nixlore.dev>
References: <334116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334116#issuecomment-2284679181
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> here, pinocchio is in python3Packages package set, when pythonSupport is active. 

Ah, indeed. It is an `mkDerivation` though, not a `buildPythonPackage`, that's why I thought it's reasonable to explicitly add the interpreter in `nativeBuildInputs`.

> propagating the build platform's packages is considerably less useful/reusable than propagating host platform's packages

What I was trying to say, and now that the sun is setting I feel less confident in the argument, is that if we propagate the build tools it might be harder to mix-n-match cross and native packages. E.g. if, downstream, we (ab)use a cross version of pinocchio (say x86_64 -> aarch64) in a native (aarch64->aarch64) build, we'll have two pythons in the build closure, one of which comes from "the past" and can't be used neither by the current host nor by target... idk, now this feels very hypothetical and abstract, maybe you're right and we should just propagate @nim65s
