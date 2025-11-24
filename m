From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/starship: doesn't put binary in PATH
Date: Mon, 24 Nov 2025 22:48:54 +0000
Message-ID: <380540.c3573043517@nixpkgs.nixlore.dev>
In-Reply-To: <380540@nixpkgs.nixlore.dev>
References: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540#issuecomment-3573043517
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The expectation in NixOS is that `programs.*.enable` adds the program to `environment.systemPackages`.

I confused myself with this when re-reading my previous comment, so I wanted to point this out:

[`mkPackageOption`](https://noogle.dev/f/lib/options/mkPackageOption) takes a `nullable` argument, but I don’t think it’s the right thing for this case – you _need_ the package to set up the prompt, even if it’s not on the path, so a `null` package would still need to grab one from _somewhere_, so allowing it to be `null` is a bit misleading.
