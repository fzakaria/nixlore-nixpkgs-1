From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lgogdownloader: disable GUI by default and enable build on darwin
Date: Mon, 07 Apr 2025 09:32:00 +0000
Message-ID: <396299.c2782694722@nixpkgs.nixlore.dev>
In-Reply-To: <396299@nixpkgs.nixlore.dev>
References: <396299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396299#issuecomment-2782694722
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 396299`
> 
> Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/14296719280
> ### `x86_64-darwin`
> ❌ 1 package failed to build:
> 
> 
> ### `aarch64-darwin`
> ❌ 1 package failed to build:

I realized that I built the package with `sandbox = relaxed`, which explains why I wasn’t seeing the error initially. When I switch to `sandbox = true`, I can reproduce the issue on my machine. -> I updated the 'Things done' section in the initial comment accordingly.

That said, I’m unsure where the sandbox profile is being set. Is this something that `lgogdownloader` handles directly, or could a dependency be responsible for triggering the error? The logs don’t seem to suggest it’s coming from a dependency, and I don't see anything about sandboxing in `.../lgogdownloader/package.nix`, but I might be missing something.

Any pointers in the right direction would be greatly appreciated!
