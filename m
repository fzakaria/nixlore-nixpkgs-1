From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 15:47:42 +0000
Message-ID: <310158.c2118863111@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118863111
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `aarch64` worked ([ofborg log](https://github.com/NixOS/nixpkgs/pull/311809/checks?check_run_id=25025004125)) in the initial packaging because that had tests disabled ([`doCheck = false;`](https://github.com/NixOS/nixpkgs/pull/311809/files#diff-5b2ef1684c44de7cc4b71e1faa99bff59cb4d9497e1c207ecd4b3213b4f461fbR26)) and the problem only occurs in `checkPhase`.

I'll disable tests for non-x86_64 archs until a solution is found.
