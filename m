From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 03 Jul 2024 04:47:23 +0000
Message-ID: <322573.c2205093305@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2205093305
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i hacked my way backward into a working build
the following ?devDependencies? gave me issues for some reason.
```
typescript
eslint
prettier
```
i have removed them from the node_modules in the script directly,
this is pretty hacky and makes me feel bad.

I think pnpm may be pulling these in for one reason or another.

it seems to be 'fine' without them, it may be better if anyone knows either

- a way to force pnpm not to include devdependencies
  - https://github.com/pnpm/pnpm/issues/2411  
- a way to provide pnpm the dependencies that already exist as packages
  - i think there is an obvious way in nix to do this but i'm not sure

i've got no idea what i'm doing. i feel like there should be a better way to handle the pnpm cache and node_modules, but i'm not sure. this is the first time in years i've built a javascript project, and i'd never used pnpm before this. kind of hoped pnpm.fetchDeps would do all this but i'm guessing the workspace thing is a blocker there. I also am wondering if there are some other flags that should be used in the build process.
