From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Sat, 26 Apr 2025 10:22:38 +0000
Message-ID: <399404.c2832016927@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2832016927
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no change in which dependencies are installed into node_modules, including native dependencies whose hashes are missing in the yarn.lock file.
They would have been downloaded by the `yarn install` in the FOD before this change too, just without verifying any hashes.

I don't know which of grafana's dependencies use node-gyp, but it's the same dependencies that would have used it before. A quick grep on the build logs reveals that `@tree-sitter-grammars/tree-sitter-yaml` seems to be one of them.


The missing-hashes.json file is needed, because yarn requires some cache files whose hashes are missing from yarn.lock to perform a normal `yarn install`. This has nothing to do with node-gyp.
