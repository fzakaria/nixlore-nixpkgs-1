From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Fri, 04 Jul 2025 15:11:35 +0000
Message-ID: <299542.c3036643218@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3036643218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately this `optionalAttrs` needs to go in `passthru.tests`. It's the part that would implement the idea "pkg.tests.nixos on darwin is not testing the darwin package. Thus, it shouldn't be there."

I don't understand why it needs to be in `passthru.tests`. `passthru.tests` needs to call `.setPackage`, so the conditional could sure also be in there? If `.setPackage` just returns an empty attrset, there will be an "empty passthru test", which is exactly what we want on darwin, right? What am I missing?
