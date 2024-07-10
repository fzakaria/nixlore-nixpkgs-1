From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 10 Jul 2024 06:44:07 +0000
Message-ID: <308283.c2219685469@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2219685469
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I like that `buildPackages` approach, although that would be a lot of manual work to fix up and I'm not sure if I'm missing any footguns/side effects.

EDIT: Actually I would like there to be an extra toggle somewhere to avoid the overhead of the `buildPackages` dependency if people are not interested (e.g. I would hate to have to pull in a huge closure from buildPackages because some random dependency in my cross build that I don't use directly wants to generate shell completions). So
* If `stdenv.buildPlatform.canExecute stdenv.hostPlatform`: generate the completions are usual
* Else if `forceShellCompletions = true` : generate the completions via `buildPackages`
* Else: do not generate the completions at all (and avoid the build error for not having the files at the end)

Ideally I would like `forceShellCompletions` to have a global default for all packages that can be changed by the user as well.
