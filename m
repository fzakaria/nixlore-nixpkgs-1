From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sat, 04 Oct 2025 11:51:00 +0000
Message-ID: <408168.rc2403932570@nixpkgs.nixlore.dev>
In-Reply-To: <408168.rc2384014034@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.rc2384014034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2403932570
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
> @@ -23,6 +23,11 @@ buildGoModule rec {
>      })
>    ];
>  
> +  postInstall = ''
> +    cp ${src}/docopts.sh $out/bin/docopts.sh
> +    chmod +x $out/bin/docopts.sh

Oops, I saw this notification late at night and then forgot you had reviewed this until now, sorry for the late reply and thanks for taking a look!

Thanks for the tips, didn't know about either of those.

> I guess that docopts.sh is a standard feature of this package, so maybe a comment here isn't that helpful...

Yeah, I think it's very standard. But I'm not sure what you are getting at about the comment, do you want me to change something?

> Also, it would be worth consider patching docopts.sh to use binaries from the right paths from the get go (like grep, awk, getopts) but I'm not familiar with docopts so I don't know if that's a good idea

Hm, that's a good point. [When I actually used this library](https://github.com/bjackman/kernel-benchmarks-nix/blob/05932b8fef91fad5ebc345765577a79b18b189b4/packages/benchmark-and-import.nix#L13), I explicitly included its dependencies there which seems wrong. 

My first reaction here was , can't we use something like `propagatedBuildInputs`? I think the downside there is that then anyone who uses `docopts` is also gonna have `docopts`s dependencies in their `PATH`, which they might not want. So I guess we do want to patch it.

First I tried to write a test for this to check that it failed without the explicit dependencies, but the tests passes regardless, I think this is because of `stdenv` having this kind of stuff by default. Decided to give up on testing it for now (happy to do this as a followup if you know a good way to do it).

---

- [x] Drop `${src}`
- [x] Drop `chmod`
- [x] Patch in the dependencies
- [ ] "so maybe a comment here isn't that helpful" - not sure I understand this

PS I force-pushed with the updates. Not sure what the norm is here, let me know if there's a different preference!
