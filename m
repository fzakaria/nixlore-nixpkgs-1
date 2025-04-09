From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: fix some builds
Date: Wed, 09 Apr 2025 20:49:59 +0000
Message-ID: <397451.rc2036123096@nixpkgs.nixlore.dev>
In-Reply-To: <397451.rc2036066488@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev> <397451.rc2036066488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451#discussion_r2036123096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2969,6 +2969,9 @@ self: super:
>      }))
>  
>    ];
> +
> +  # jailbreak to allow hedgehog >= 1.5

> * Adding a date to the comment so that we can later quickly see how bitrotten it is.

My experience from #381006 and #381264 was, that the date was not really helpful. Much more helpful was the exact specification of which dependency exactly needed to be jailbroken.

At the same time, I found many packages, where the original bounds had been fixed, but new bounds were relaxed with the jailbreak in the meantime.. which meant, that I just updated the comments. Kinda pointless.

I did most of the jailbreaking here to get some numbers and my gut feeling was right: There are a lot of packages that just need to be jailbroken to build. I believe we can save some effort by just doing `--allow-newer` by default, as proposed elsewhere.

Nonetheless: The addition of the date is clearly the easiest thing to do, so no objection.

>  * Adding a link to an upstream issue. In theory jailbreak is a last ressort, we should really nudge upstream to get there shit together.

This would imply reporting the issue upstream first... which I have not done, so far, because... my theory is different, as written above. I think jailbreaking should **not** be a last ressort, it should be the default.

That is, if our interest here is the maintenance of the nixpkgs package set.

Checking those bounds and reporting them upstream is mostly a thing to help the greater haskell eco-system, not a nixpkgs-thing. That being said: Even if we jailbreak by default, we might still be able to generate some reports which list all kind of packages which built fine despite using newer packages than their bounds allow. We could still create issues upstream in the sense of "package X builds fine with dependency Y in version Z in nixpkgs, consider bumping".

> * Adding an assert on the current version of the package with the comment, that the jailbreak can probably be dropped on the next release.

Ah, I had not seen that style before. Just looked it up, yeah seems sensible.

TLDR: I am not opposed to any of the 3, but I'd really first like to discuss the whole "allow newer by default" proposal. I think it could save us quite some effort.
