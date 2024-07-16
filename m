From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Tue, 16 Jul 2024 11:27:15 +0000
Message-ID: <327063.c2230657571@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2230657571
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, can we detect the cases in which this is being used without need? An empty `outputHashes` might be a good indicator, but I've seen projects that don't even provide their own `Cargo.lock` in-repo (like https://github.com/sched-ext/scx).

If we could throw errors in completely useless usages (suggesting using `cargoHash` instead), we could slow down the burden until we reinvent the wheel with something more efficient…
