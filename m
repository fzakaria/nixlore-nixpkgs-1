From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Remove all uses of `lib.mdDoc`
Date: Mon, 22 Apr 2024 12:33:04 +0000
Message-ID: <300735.c2069280522@nixpkgs.nixlore.dev>
In-Reply-To: <300735@nixpkgs.nixlore.dev>
References: <300735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300735#issuecomment-2069280522
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving a reasonable deprecation period is how we should handle anything removed from `lib`. In this case it was removed from hm and nix-darwin fairly quickly, but apparently we still have [a lot more consumers using this function](https://github.com/search?q=mddoc+lang%3Anix&type=code). At the very least they should know why they are getting this error for now.

> Currently, `lib.mdDoc` still seems to exist but print a warning (see #304277) which consequently makes our builds fail

Besides, I do find it a little strange that simply _defining_ the function in nixpkgs _without using_ it would fail the CI.
