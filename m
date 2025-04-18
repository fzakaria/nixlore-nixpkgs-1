From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNodePackage: enable strictDeps, unbreak some packages on Darwin
Date: Fri, 18 Apr 2025 22:34:48 +0000
Message-ID: <362151.r2779551627@nixpkgs.nixlore.dev>
In-Reply-To: <362151@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151#pullrequestreview-2779551627
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation of ~all node packages is still broken with
`/nix/store/bqrjzkfysqlpvff1rhvy8pqs6ggiigiz-nodejs-aarch64-unknown-linux-gnu-22.14.0/bin/node: cannot execute binary file: Exec format error` ([full logs](https://paste.fliegendewurst.eu/BzRIDa.log))
Previously, node was not found at all.

Most likely the propagated nodejs and python are not spliced properly.

Still, the PR is an improvement to the status quo.
