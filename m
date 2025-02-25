From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.python312Packages.psycopg
Date: Tue, 25 Feb 2025 21:34:07 +0000
Message-ID: <366014.c2683347745@nixpkgs.nixlore.dev>
In-Reply-To: <366014@nixpkgs.nixlore.dev>
References: <366014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366014#issuecomment-2683347745
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for this being a performance issue, it builds fine when I do it inside WSL, but not inside my VirtualBox testing VM. 

> If you're performance constrained, you can try:
> - Building as much as you can with --keep-going
> - Once the build fails, build again with --max-jobs 1 to prevent sharing resources across builds
> - If the build succeeds, cancel the rest and build again without --max-jobs to build downstream packages concurrently
