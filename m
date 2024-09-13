From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override Python when used with `withPackages` or `buildEnv`
Date: Fri, 13 Sep 2024 23:32:32 +0000
Message-ID: <341482.c2350702190@nixpkgs.nixlore.dev>
In-Reply-To: <341482@nixpkgs.nixlore.dev>
References: <341482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341482#issuecomment-2350702190
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I tried:
```
          python311 = (super.python311.overrideAttrs (_: {
            # name = "python-now";
            NIX_CFLAGS_COMPILE = "-Wl,-z,now";
            doCheck = false;
          })).override { self = self.python311; };
```
That also fails. It's not clear what I need to override for self.
