From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Mon, 02 Sep 2024 19:55:40 +0000
Message-ID: <332758.c2325251619@nixpkgs.nixlore.dev>
In-Reply-To: <332758@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2325251619
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  kulala-nvim = super.kulala-nvim.overrideAttrs {
    dependencies = with self; [ (nvim-treesitter.withPlugins (p: [ p.http ])) ];
  };
```
The problem with that approach is that it seems to override the user configuration. For me, I have `nvim-treesitter.withAllGrammars` set, but it gets overridden, disabling all other TS grammars.

I personally would merge the PR as it is.
