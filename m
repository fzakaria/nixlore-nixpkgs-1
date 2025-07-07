From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Mon, 07 Jul 2025 19:01:09 +0000
Message-ID: <417836.c3046231138@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-3046231138
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to add some extra info:
there are quite a few packages that do not use `cd` or `pushd` to go into the `$out` directory. Instead they delete/move the conflicting package from the cwd.

Also, here's my take on the script to search for potential files (needs ripgrep installed):
```sh
rg "pytestCheckHook" -l | xargs rg "preCheck" -l | xargs rg " cd | pushd | rm | mv " -l
```

Swap out the last `-l` for `-C2` to see the matches and the lines around them
