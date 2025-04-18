From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross git
Date: Fri, 18 Apr 2025 19:01:04 +0000
Message-ID: <396701.c2816031635@nixpkgs.nixlore.dev>
In-Reply-To: <396701@nixpkgs.nixlore.dev>
References: <396701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396701#issuecomment-2816031635
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I can reproduce the same error in a non cross build by setting `perlSupport = false;`, so it seems like `perlSupport = true;` is now needed to build the docs. 

@primeos, @wmertens , @globin , @kashw2: 

Any of you understand how perl is used when generating the docs? I tried tweaking some of the places where `perlSupport` is referenced, but couldn't find an easy fix.

If there is not an easy fix, it might be worth just disabling `withManual` when `perlSupport` is disabled.
