From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libcxx
Date: Wed, 22 Jan 2025 13:40:38 +0000
Message-ID: <375745.c2607280657@nixpkgs.nixlore.dev>
In-Reply-To: <375745@nixpkgs.nixlore.dev>
References: <375745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375745#issuecomment-2607280657
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that warning was introduced in https://github.com/NixOS/nixpkgs/pull/323869 (commit fc590fdd053b8eee03385d4cff4d71ead4c71547).

I tried reverting that commit, and that actually fixes the failing test.

So now we can either go into the direction of
* just reverting that commit or
* finding out what the actual issue is that the commit causes and addressing it.

If what's going wrong only happens in the tests, then disabling the one test might also be an option.
