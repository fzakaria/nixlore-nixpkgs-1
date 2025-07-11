From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Fri, 11 Jul 2025 14:48:59 +0000
Message-ID: <419255.c3062617168@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3062617168
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on the progress:

The build for the fresh-init-cli works now, which is certainly cool, since it is a large project with many dependencies.

Currently binary builds for packages with imports from `esm.sh` don't work. I'm planning to fix that.

When building the fresh-init-cli, I noticed that the way this builder works currently is extremely slow, since it will create **separate derivations per file** of a jsr dependency. This means a lot of disk io for many imports of large jsr packages.
I chose this method until now, since it allows completely inferring the hashes from the deno.lock file for jsr packages. Also it makes the caching extremely granular, which results in less refetching. But the price might be too steep. Also the way emilazy makes it sound, importing the hashes from the lockfile, does not seem to be a viable solution anyways.
