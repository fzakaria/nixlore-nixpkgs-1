From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't call a program `log`
Date: Sat, 28 Jun 2025 14:49:49 +0000
Message-ID: <354057.c3015380643@nixpkgs.nixlore.dev>
In-Reply-To: <354057@nixpkgs.nixlore.dev>
References: <354057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354057#issuecomment-3015380643
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting out that rule skipping anything called `log` does indeed successfully put such programs into `bin` (finally!):

https://github.com/nobodyinperson/nixpkgs/commit/b53a4ac1bbe0c8772f3d7bc50288ce4c15ecd77a

However, as so much depends on `pkgs.buildEnv`, changing it directly causes a mass rebuild, which I didn't test (only in repl, see above commit description).

I tried (and failed miserably) allowing to pass a fixed `builder` to `pkgs.buildEnv`, so one could for example only change it for the `system.path` setup, not for anything that happens to use `buildEnv`:

https://github.com/nobodyinperson/nixpkgs/commit/bae71667518170d12d9821ce290058d9f48b4e50

But this does not work, and I don't have the faintest idea why. The included vm still doesn't get a `log` in its path and it seems the specified fixed builder is not even used. Maybe a guru can enlighten.
