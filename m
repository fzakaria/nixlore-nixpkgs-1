From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure of ldc-built programs is too large
Date: Sun, 30 Mar 2025 22:17:12 +0000
Message-ID: <324306.c2764771462@nixpkgs.nixlore.dev>
In-Reply-To: <324306@nixpkgs.nixlore.dev>
References: <324306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324306#issuecomment-2764771462
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@CyberShadow](https://github.com/CyberShadow) are there any more cases where `ldc` is bloating the closure size?

Yes, I don't remember all of the details, but that fixed only one of the specific cases.

> Also: should we actually patch the compiler so that any `/nix/store` prefixes embedded into the file via `assert` or `__FILE__` get replaced with something else?

IMHO, this is fine as long as it is not completely useless (e.g. it aids debugging) and it does not cause the closure to be unjustifiably big. #324400 put the referenced standard library source code in its own derivation output, so the paths are still valid, but don't pull in the rest of the compiler.

I opened https://github.com/ldc-developers/ldc/issues/4695 upstream for the shared library counterpart, in case someone experienced with CMake wants to have a look.
