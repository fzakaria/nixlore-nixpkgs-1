From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 11:19:14 +0000
Message-ID: <403091.c2849156104@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849156104
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so: if I just *recompile* my `pocl` (without any of the changes in your last commit), it works fine without any illegal instruction errors.

My guess is that `pocl`'s CPU-detection detected Hydra's CPU, which might have features my CPU doesn't have.
And Hydra is the one which populates the cache: so anyone who downloads the package from cache.nixos.org will get a build specifically made for hydra's CPU.

Not sure what to do about this.
