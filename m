From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 16 Jul 2025 19:58:02 +0000
Message-ID: <419026.c3080128350@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3080128350
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've re-ran [this review](https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3075612436) ([here](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/16327444156)), and it is _still_ failing to build idea-community-src, pycharm-community-src, and animeko.

I see the same issue when [reviewing](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/16327438719) https://github.com/NixOS/nixpkgs/pull/425529, and the issue started when changing jetbrains-jdk, so that seems to be the issue.

IIUC, jetbrains-jdk is tightly coupled to the source-built IDEs, so it is usually updated in sync with them.

I'm not surprised that toggling __structuredAttrs would have unexpected consequences, since that is a wide-reaching change that impacts how derivation attrs are exposed as shell variables, meaning the various hooks, phases, etc must use different bash syntax (e.g. space-separated lists vs actual bash arrays).
