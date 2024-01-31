From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openai-triton crashes trying to use `ldconfig -p`
Date: Wed, 31 Jan 2024 21:20:47 +0000
Message-ID: <285307.c1919989551@nixpkgs.nixlore.dev>
In-Reply-To: <285307@nixpkgs.nixlore.dev>
References: <285307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285307#issuecomment-1919989551
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still add a patch to test if `addDriverRunpath.driverLink` exists, in addition to checking the environment variable. Otherwise somebody needs to set the variable, which we can't conveniently do in a python module

As for the upstream, we could consider opening an issue suggesting that they use `dlopen()`+`dlinfo()` instead of `ldconfig`, and that maybe they eventually transition to rely on nvidia-container-toolkit/CDI (which we/nixpkgs probably should support as the default means of discovering the driver, assuming that nvidia eventually removes their ldconfig hacks too)
