From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 03:31:18 +0000
Message-ID: <383282.c2675983219@nixpkgs.nixlore.dev>
In-Reply-To: <383282@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#issuecomment-2675983219
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would err on the latter side of not doing a bunch more refactoring since it is more in line with the others. It seems there are a lot of fundamental things that would need to happen before that structural typing thing would even need possible. Many configs out there have a nested `types.nullOr types.attrset` to throw in a little config for different reverse proxies, to which many are pretty basic & could use the `h2o` instead of `nginx` key. It would be neat to see a higher level abstraction to plugin in the different components, but I think even that could come at the complexity cost of needing to know yet another abstraction (hence why many dipped out on OO trying to make the god interface for everything).
