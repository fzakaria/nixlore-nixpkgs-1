From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Thu, 24 Apr 2025 12:21:42 +0000
Message-ID: <401420.c2827419961@nixpkgs.nixlore.dev>
In-Reply-To: <401420@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#issuecomment-2827419961
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These changes build fine on `x86_64-linux` and `aarch64-linux`.
> 
> I am not quite sure about the conventional way of fixing paths of run‐time dependencies in nixpkgs, but I think that it would be possible to achieve this also by either:
> 
>     * Replacing the binary names without introducing a patch, by directly replacing the string literals, which might ease maintenance of the package, or
> 
>     * wrapping the binary and adding the dependencies to its `PATH`.

I am not sure directly replacing the strings is a good idea since it's rather hard to grep for these binary names since they exist elsewhere as part of the documentation, other variables, etc. The practice of patching with `@x@` and then using `replaceVars` or `substituteInPlace` seems to be in quite wide use in nixpkgs, but I agree that the extra maintenance burden is not ideal.

I guess the second option is viable as well, I suppose using `wrapProgram`? Not sure if there's a downside to this.
