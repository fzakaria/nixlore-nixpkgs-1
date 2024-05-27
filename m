From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Mon, 27 May 2024 14:27:15 +0000
Message-ID: <297775.c2133596843@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2133596843
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I'm very busy with with work and has renovations these days so I won't be able to help much with this. What I would try first is to pin down what dependecy of elm is failing to build by narrowing things down. My theory is that problem is with haskell-tls. First you'll need to identify it. Once that's done check relevant points from @toonn to fix it by overriding the depndecy: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2075063710

The problem seems to be related to call to Apple's security utility which we need to get from the OS. That I think should be the only problem there is. Once the dependency is able to call security, it should succeed compiling I think.
