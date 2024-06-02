From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Sun, 02 Jun 2024 14:53:22 +0000
Message-ID: <310373.c2143888163@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2143888163
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo

> ````
>   version ? "0.1.0",
>   src ? fetchFromGitHub {
>     owner = "foobar";
>     repo = "foo";
>     # here we can reuse `version` like before - or not! `src` and `version` are no longer tied
>     # but both are still reusable, overridable, and accessible
>     rev = "v${version}";
>     hash = "...";
> ````

But then, when you override the `version`, the hash will break it.

I agree with @Scrumplex's examples above, putting `src` into the inputs this way is superior. I would totally support an RFC wanting to allow doing that.

Also my https://github.com/NixOS/nixpkgs/pull/316668 seems very relevant here, given it introduces a bunch of `lib.sources` functions that can be useful here.
