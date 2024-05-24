From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Add rpc and remove mpi support
Date: Fri, 24 May 2024 15:57:13 +0000
Message-ID: <313525.r2077312250@nixpkgs.nixlore.dev>
In-Reply-To: <313525@nixpkgs.nixlore.dev>
References: <313525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313525#pullrequestreview-2077312250
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I suspect that there aren't any users specifying `mpiSupport = true;`; if that were a concern, we could add a little throw statement so this derivation would fail with a meaningful error for them. But I think the default behavior (no such argument) is good enough.

I did `nix-build --expr 'let p = import ./. { }; in p.llama-cpp.override { rpcSupport = true; }'` and tested the output. Looks good 👍🏻

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
