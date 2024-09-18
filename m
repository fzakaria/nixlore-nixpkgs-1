From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm: Remove withPlugins
Date: Wed, 18 Sep 2024 23:22:00 +0000
Message-ID: <340510.c2359615896@nixpkgs.nixlore.dev>
In-Reply-To: <340510@nixpkgs.nixlore.dev>
References: <340510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340510#issuecomment-2359615896
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @matklad, thanks for sharing the tip! 

I actually ran into the exact same issue, I even had the same `llm-claude-3.nix` which is fun.
The change above will bring the `llm` cli into the environment, however, it also brings the `python3` along with all it's luggage. I've got

```
❯ nix-env -i -f ./pkgs/llm/default.nix
[...]
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: llm_claude_3
building '/nix/store/653s99nry3j1lm72xcs5g8shavhm1lws-python3-3.12.5-env.drv'...
created 405 symlinks in user environment
building '/nix/store/p6ch3h9ycb5azkl3ygj7094ayvs311l6-user-environment.drv'...
```

So the environment holds python now which to me it is not an option since I use precise versions per project and no need for me to have python installed globally so I made a wrapper:

```nix
runCommand "llm" { } ''
  mkdir -p $out/bin
  ln -s ${pyWithPackages}/bin/llm $out/bin/llm
''
```
to reduce the footprint. 

For those who may be interested in Claude3.5 use, here is the full version of my `llm` with Claude 3.5 models support - https://gist.github.com/olebedev/b87f1f573be817530f2254b43ea936dc
