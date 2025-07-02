From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 07:46:02 +0000
Message-ID: <419604.c3026814947@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3026814947
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Don't know if yarn is easier to build w/ nixpkgs.
> 
> There's mkYarnPackage, so that would be a lot easier
> 
> We would need to get a yarn.lock committed upstream, as putting it in nixpkgs is probably not okay (@thdxr would y'all be okay with that?)
> 
> [nixos.org/manual/nixpkgs/stable#javascript-upstream-package-manager](https://nixos.org/manual/nixpkgs/stable/#javascript-upstream-package-manager)

The `mkYarnPackage` function is planned to be deprecated in the near future (see https://github.com/NixOS/nixpkgs/issues/324246). Therefore, we should use `yarnConfigHook` and `yarnBuildHook` instead. 

I have started updating the derivation accordingly, but a working solution is not ready yet. For now, I will generate a `yarn.lock` file and include it in `nixpkgs`.
