From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.mu4e: patch in mu binary
Date: Fri, 21 Mar 2025 14:56:38 +0000
Message-ID: <391791.c2743615707@nixpkgs.nixlore.dev>
In-Reply-To: <391791@nixpkgs.nixlore.dev>
References: <391791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391791#issuecomment-2743615707
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, another way other than patching to make binary available to Emacs is:

```nix
emacs.pkgs.withPackages ( epkgs: [ pkgs.cowsay epkgs.foo ])
```

All these three ways (the above two and `propagatedUserEnvPkgs`) have different pros and cons.
