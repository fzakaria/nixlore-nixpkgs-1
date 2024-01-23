From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rusticl broken: "GLIBC_2.38 not found"
Date: Tue, 23 Jan 2024 18:42:03 +0000
Message-ID: <283259.c1906698620@nixpkgs.nixlore.dev>
In-Reply-To: <283259@nixpkgs.nixlore.dev>
References: <283259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283259#issuecomment-1906698620
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaaaah, the problem was that I tried running clinfo via `nix-shell -p clinfo`. The system is built with flakes, but nix-shell still uses the old channels that hadn't been updated in months. `sudo nix-channel --update` fixed it.
