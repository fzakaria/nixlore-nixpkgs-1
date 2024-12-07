From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Pycharm Community version mismatch
Date: Sat, 07 Dec 2024 04:49:15 +0000
Message-ID: <304755.c2524875579@nixpkgs.nixlore.dev>
In-Reply-To: <304755@nixpkgs.nixlore.dev>
References: <304755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304755#issuecomment-2524875579
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into this... no surprise the wrong version starts. The `idea-community-src` package is built from [source/default.nix](https://github.com/NixOS/nixpkgs/blob/0abc80da7fccfe6104ec9657c343ac4229ace612/pkgs/applications/editors/jetbrains/source/default.nix), which hasn't been updated in 6 months! The `pycharm-community-src` (with an `pycharm-community` alias on Linux) package has the same problem.

The reason it's tagged with the wrong version is because the version is taken from `versions.json`, with no checks or guarantees that the version in sources matches.

(I think this is related to symptoms from #281648. While the entry point is different (nix-shell/nix-env), the times at which people mention the symptoms changing or working workarounds kinda lines up with [when](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/editors/jetbrains/source) the sources file was updated, lol.)

---

Pinging @GenericNerdyUsername again, due to this refactor commit: https://github.com/NixOS/nixpkgs/commit/3b53d2b1378e9c9a6aea1b9137f51bc69bc45184
