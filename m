From: "tarunbod" <tarunbod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: add gfx1200 and gfx1201 to gpuTargets
Date: Sat, 07 Jun 2025 23:25:57 +0000
Message-ID: <414610.c2953205726@nixpkgs.nixlore.dev>
In-Reply-To: <414610@nixpkgs.nixlore.dev>
References: <414610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414610#issuecomment-2953205726
X-GitHub-Login: tarunbod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first time contributing so bear with me here, but I tried running a `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 414610"` and I keep running out of memory on my system (I have 64 GB). How else can I validate this?

Edit: I ran the following which all completed successfully:

```shell
$ nix-build -A pkgs.rocmPackages.rocm-tests.passthru.tests.ollama
$ ./result/bin/ollama serve

# in another window
$ ./result/bin/ollama pull llama3.2:1b
$ ./result/bin/ollama run llama3.2:1b hello
Hello. Is there something I can help you with or would you like to chat?
```
