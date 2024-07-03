From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 03 Jul 2024 09:01:16 +0000
Message-ID: <322573.c2205475356@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2205475356
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i hacked my way backward into a working build the following ?devDependencies? gave me issues for some reason.
> 
> ```
> typescript
> eslint
> prettier
> ```

I didn't have those packages installed; I guess that's why I didn't encounter an issue here.

> i have removed them from the node_modules in the script directly, this is pretty hacky and makes me feel bad.

It seems there are `pnpm why` and `pnpm remove` commands which could be used for helping to understand what is really required here and removing if the packages are already available but it does look like a bit of effort to dig deep into this.

> I think pnpm may be pulling these in for one reason or another.
> 
> it seems to be 'fine' without them, it may be better if anyone knows either
> 
> * a way to force pnpm not to include devdependencies
>   
>   * [`pnpm install --prod` installs devDependencies pnpm/pnpm#2411](https://github.com/pnpm/pnpm/issues/2411)
> * a way to provide pnpm the dependencies that already exist as packages
>   
>   * i think there is an obvious way in nix to do this but i'm not sure
> 
> i've got no idea what i'm doing. i feel like there should be a better way to handle the pnpm cache and node_modules, but i'm not sure. this is the first time in years i've built a javascript project, and i'd never used pnpm before this. kind of hoped pnpm.fetchDeps would do all this but i'm guessing the workspace thing is a blocker there. I also am wondering if there are some other flags that should be used in the build process.

I'm pretty much the same - the biggest challenge I think is trying to understand the model provided by `pnpm` and how it can fit with the `nix` model.

A couple of further points:
- I guess the `update.sh` script is redundant, right?
- Imo, it's prob worth experimenting a little with limiting the build by using the filters - I don't know how these work really and how they could affect the build, eg `pnpm --filter wrangler build` - I can look into this a little
- one thing I didn't really like in the build process is that it seems that a build of `wrangler` seems to depend on a build of `miniflare` which is assumed to be inside the same repo (and is not explicitly versioned) - this results in symlinks from the `wrangler` `node_modules` directory to the `miniflare` directory in the repo which is something that seems brittle
