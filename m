From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildNodePackage: enable strictDeps"
Date: Wed, 21 May 2025 04:36:05 +0000
Message-ID: <409271.c2896538472@nixpkgs.nixlore.dev>
In-Reply-To: <409271@nixpkgs.nixlore.dev>
References: <409271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409271#issuecomment-2896538472
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, just ran into this bug trying:

```
$ nix run nixpkgs#nodePackages.prettier -- --version
/usr/bin/env: ‘node’: No such file or directory
$ nix run github:kira-bruneau/nixpkgs/revert-node-strict-deps#nodePackages.prettier -- --version
3.5.3
```
