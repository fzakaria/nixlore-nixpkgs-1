From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ollama: 0.1.17 -> 0.1.21
Date: Wed, 24 Jan 2024 12:42:11 +0000
Message-ID: <283496.c1908050406@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496#issuecomment-1908050406
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? The patch fails:

```nix
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/viw7yp4v3f3207rgil61kqsivxjy7bs7-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/3cqcxwslq4lvrnbmqzgzvnapr9nb2wfp-disable-gqa.patch
patching file llm/llama.go
Hunk #1 FAILED at 299.
1 out of 1 hunk FAILED -- saving rejects to file llm/llama.go.rej
```

Both [disable-gqa.patch](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/ollama/disable-gqa.patch) and [set-llamacpp-path.patch](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/ollama/set-llamacpp-path.patch) fails.


Ran: `nixpkgs-review pr 283496` inside NixOS/nixpkgs -> commit a26e82d881a7e664111d4137e0d79185996e5e55 (HEAD -> master, origin/master, origin/HEAD)
