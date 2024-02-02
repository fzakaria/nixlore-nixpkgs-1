From: "luxzeitlos" <luxzeitlos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Fri, 02 Feb 2024 14:58:59 +0000
Message-ID: <285657.c1924051998@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#issuecomment-1924051998
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We don't use by-name, because we need libsForQt5.callPackage.
> 
> I think it still fits into `by-name`, if you `callPackage` the path of the package in `by-name`. There's a lot of new packages that do this to inherit from `darwin.apple_sdk.frameworks` for example.

@h7x4 thanks for the hint, but the validation does not like it if the second arg is empty.
Besides that this is stolen from `nextpnrWithGui`, which does the `libsForQt5.callPackage ../by-name...`.

Also this *does* work. Not sure if the validation is correct or not, or how to proceed here.
