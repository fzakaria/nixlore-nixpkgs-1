From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: pass nativeBuildInputs to npmDeps (for patch phase)
Date: Fri, 21 Feb 2025 14:42:22 +0000
Message-ID: <383683.c2674733329@nixpkgs.nixlore.dev>
In-Reply-To: <383683@nixpkgs.nixlore.dev>
References: <383683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383683#issuecomment-2674733329
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps could you cherry-pick this commit to #383648 and then apply another commit that will demonstrate how the change done here makes things easier for you?

For that PR, I ended up using a different approach - a fully custom fetcher - for two reasons, where fetchNpmDeps does not support the use case:
- multiple node_modules to be fetched in subdirs
- git dependencies, which fetchNpmDeps did not properly handle, probably due to the npm cache bug, I referenced

This PR removed just the first issue, I stumbled upon, where patchPhase had used `jq` and `moreutils`, and thus made fetchNpmDeps fail. Even though my approach to #383648 evolved, this fix seems obviously correct to me, so I wanted to contribute it.

If you're interested in collaborating on enabling buildNpmPackage to build #383648, then I'd be happy to use that for building it out. Right now, there isn't really a way to use this fix with that PR.
