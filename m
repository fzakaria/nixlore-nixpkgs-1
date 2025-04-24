From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Thu, 24 Apr 2025 22:20:34 +0000
Message-ID: <399404.c2828988185@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2828988185
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better if `dontFixup = true` was added to the fetcher by default: fixup phase does the patching of the shebangs, and FODs must never contain nix store paths.

(I am not sure if any other fixup phase hook would change anything, but if we do disable fixup, let's ensure that non of the hashes became invalid)
