From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 29 Apr 2025 19:37:23 +0000
Message-ID: <399404.c2840040024@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2840040024
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking 5 random apps that use `fetchYarnBerryDeps` it seems like each one has `nodeLinker: node-modules` in their .yarnrc.yml file.

The current tooling assumes we have node_modules, so I guess we should probably add `yarn config set nodeLinker node-modules` to the config hook, no?
