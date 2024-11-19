From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Tue, 19 Nov 2024 08:39:02 +0000
Message-ID: <327063.c2485041390@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2485041390
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/349360 merged, we should now have a sustainable solution which covers all uses-cases that previously needed to resort to `importCargoLock`.

While it'd be great to see, we don't necessarily need mass-migration of packages to this pattern to solve the core of this issue. If even just the newly added packages were to use `fetchCargoVendor` instead of `importCargoLock`, the unsustainable growth we've seen until now would stop and that's what this issue concerns itself with.

Thank you to @TomaSajt and everyone else involved in making this happen.

If you're interested in this topic, I'd also like to direct your attention at https://github.com/NixOS/nixpkgs/issues/327064 which concerns itself with the 1/3 of lockfile bloat that is not caused by `Cargo.lock` aswell as a few other sources of tarball size that could be avoided.
