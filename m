From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 09:16:35 +0000
Message-ID: <409306.c2897220653@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897220653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the very well written report @0n-s . Before commit https://github.com/NixOS/nixpkgs/commit/263297b4e5d3aa820be4b98e20e00a40e33aa4e7 , the `LANGUAGE` environment variable was only added to the environment and wasn't considered when building the list of required locales to install - hence @FliegendeWurst's solution:

> Solution is to set `env.LANGUAGE` instead of `i18n.extraLocaleSettings.LANGUAGE‌`

Seems valid and should provide you the same behavior as before commit https://github.com/NixOS/nixpkgs/commit/263297b4e5d3aa820be4b98e20e00a40e33aa4e7 .

> > The module should parse LANGUAGE as a list and compile each one.
> 
> Won't work for some values of $LANGUAGE, I think.

I agree with this too, and even before commit 263297b4e5d3aa820be4b98e20e00a40e33aa4e7 , `i18n.extraLocaleSettings.LANGUAGE‌` wasn't parsed.

It would have been nice if @gravndal, who wrote #179194, would have explicitly wrote the idea behind the `LANGUAGE` filtering which might have helped us avoid this breakage.

@FliegendeWurst I tend towards reverting my 263297b4e5d3aa820be4b98e20e00a40e33aa4e7 commit, and writing in the options' documentation that `LANGUAGE` is ignored when building the list of locales required for install. What do you think?
