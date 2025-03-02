From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.angr: 9.2.141 -> 9.2.144
Date: Sun, 02 Mar 2025 22:23:01 +0000
Message-ID: <385864.c2692938358@nixpkgs.nixlore.dev>
In-Reply-To: <385864@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864#issuecomment-2692938358
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(psjsus shared the file with me.)

So angr requires the old interface of uvicorn here

https://github.com/angr/angr/blob/dab1cd35681dd9987298a93beb779c35b16ad588/angr/state_plugins/unicorn_engine.py#L31

dropped from unicorn here

https://github.com/unicorn-engine/unicorn/commit/247d643f2f178d6dd7fe016147cd2b32939c2029#diff-8633cd982589e7959e080ac0de235ae2d3b1f013642b3d91ef2d7f2ac6e2a2ffL74

The fix is for upstream angr to update their code, since we cannot downgrade `unicorn` in `python3Packages`
