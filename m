From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove test & runtime dependencies from build time closure tracking issue
Date: Wed, 06 Dec 2023 08:08:20 +0000
Message-ID: <272178.c1842372321@nixpkgs.nixlore.dev>
In-Reply-To: <272178@nixpkgs.nixlore.dev>
References: <272178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272178#issuecomment-1842372321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been rather inactive these last years, but I'm happy to see changes like these and I'll try to provide some feedback, though I am pretty sure these items are nothing new. While I prefer we had some Nixpkgs-wide RFC on how we handle package sets, that hasn't really happened, and so I blocking larger changes any longer does not make sense anymore either.

### Separate tests
Running tests in a separate derivation we should definitely do, but we do need to ensure Hydra for Nixpkgs will pick this up. Users outside Nixpkgs can stay with `separateChecks = false` for the time being.

### Avoid propagation
At the time I explored various ways to get rid of the current propagation. One way is as done here, using evaluation. The other, was to just write a *different* file to the store with the runtime dependencies, essentially implementing the propagation ourselves. At the time Eelco was of the opinion we should not do this via the evaluator but instead always use such a file during build-time for performance-reasons. I don't know have any strong preference anymore on whether we use a function or a hook, though I imagine the hook would be easier for polyglot projects.

### Circular dependencies
The circular dependencies issue could be resolved by building wheels in a separate derivation. Installation then becomes a very lightweight step. 

### Interface change
I've been for a while of the opinion that we should aim to get rid of builders such as `buildPython*` and express everything with just hooks. At the same time, when we split testing out, our users would want some "support" for that, which `buildPython*` would provide. In my opinion the Nixpkgs Python builder is relatively "low-level" and should stay "close" to semantics used in Nixpkgs, even if that may make it more confusing for users. Convenient interfaces could be provided by third-parties, e.g. using the module system.
