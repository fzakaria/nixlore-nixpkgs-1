From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Fri, 04 Jul 2025 10:53:33 +0000
Message-ID: <409848.c3035573972@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3035573972
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you're talking about `fetchFromGitHub`'s `fetchSubmodules` flag.
`fetchFromGitHub` has two modes: either it uses `fetchurl` to fetch a `.tar.gz` archive of the repo or it uses `fetchgit` to fetch the repo directly through git.
`fetchFromGitHub` uses `fetchgit` if `fetchSubmodules` is set to true, which is why you're only having issues with those packages.
The issue is with `fetchgit` / `nix-prefetch-git`.

Could you try out some of the thing in my previous comment?
AKA. copying the `nix-prefetch-git` implementation out into your own `.sh` file so that you can check if it works like that.

If it doesn't work, please log your env-vars before the call to git that fails.
If you compare it with your normal environment we might be able to figure out what's wrong.
