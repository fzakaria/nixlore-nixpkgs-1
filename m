From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.config.allowUnfree = true` noop after rebuild when `nix.channel.enable = false`
Date: Sat, 16 Nov 2024 01:23:25 +0000
Message-ID: <356209.c2480262975@nixpkgs.nixlore.dev>
In-Reply-To: <356209@nixpkgs.nixlore.dev>
References: <356209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356209#issuecomment-2480262975
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the clarification. I only remember this being a factor though after setting `nix.channel.enable = false;`, but I may be mistaken.

I would say the current error text doesn't convey this fully. In the interests of making a PR to better it, here's the current text:

```text
a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "google-chrome"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

My question is: if **a** is intended to be temporary and **b** is not intended to cover the installed system, and **c** involves non-declarative config outside of the flake, _what is the correct way to set this option so it applies to the built system?_
