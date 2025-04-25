From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Fri, 25 Apr 2025 11:21:07 +0000
Message-ID: <397639.c2830140666@nixpkgs.nixlore.dev>
In-Reply-To: <397639@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#issuecomment-2830140666
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A short explanation for the changes I pushed:

The dependency `fastify-socket.io@npm:5.1.0` runs a `npx only-allow [...]` in its postInstall script. This is evil, because only-allow is not specified as a dependency of fastify-socket.io, so it is not present in the cache and npx will go and download the latest version of only-allow, which is obviously not reproducible.

So I added a patch to the package.json and yarn.lock to add only-allow as a dependency, which means npx will use the existing installed version at that point.
We should consider making an upstream PR to add only-allow to the dependencies in https://github.com/ducktors/fastify-socket.io/.

Next, I ran into the issue that the only-allow script would not run, because it has a shebang with `#!/usr/bin/env` which does not exist in the sandbox. I split the "yarn install" in yarnBerryConfigHook in two parts, and added a patchShebangs in between, similar to how npmConfigHook does it.

I did not consider skipping the build scripts entirely, because I don't know if that impacts the functionality of the app now or in the future. This might be an option for you if you know the application well and can confirm that it works without them.
