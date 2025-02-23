From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: use --suffix to runtime environment vars
Date: Sun, 23 Feb 2025 15:43:30 +0000
Message-ID: <384353.r2635636074@nixpkgs.nixlore.dev>
In-Reply-To: <384353@nixpkgs.nixlore.dev>
References: <384353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384353#pullrequestreview-2635636074
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think what you want here is `--prefix PATH : ${lib.makeBinPath runtimeDependencies}`

This will ensure that maelstrom picks up its dependencies from nixpkgs (and not another version installed somewhere else on your system), whilst falling back to your system PATH for any other executables. 

Also see comment by @TomaSajt regarding commit message format.
