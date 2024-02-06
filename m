From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.bash-language-server: Add shellcheck to bin path
Date: Tue, 06 Feb 2024 20:47:39 +0000
Message-ID: <285146.c1930725547@nixpkgs.nixlore.dev>
In-Reply-To: <285146@nixpkgs.nixlore.dev>
References: <285146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285146#issuecomment-1930725547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please refactor the package to use buildNpmPackage and fix this issue there #229475
> 
> Bash-language-server uses pnpm which we don't currently have tooling for (#231513). Thus it's impossible to build bash-language-server from source unless we vendor a `package-lock.json`.

Here's my try: https://github.com/NixOS/nixpkgs/compare/master...dotlambda:bash-language-server-buildNpmPackage
It doesn't build yet because there are two separate `package.json` and lock files in the repo and we'd have to run `npm install` for both of them.
