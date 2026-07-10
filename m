From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evalModules: Imports dont work in types.submodule
Date: Fri, 10 Jul 2026 13:58:21 +0000
Message-ID: <377575.c4936090004@nixpkgs.nixlore.dev>
In-Reply-To: <377575@nixpkgs.nixlore.dev>
References: <377575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377575#issuecomment-4936090004
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth mentioning that this workaround works, if you want to use `imports`, `options`, `_class`, etc:
```nix
eval = evalModules {
    modules = [
      {
        options.foo = lib.mkOption {
          type = lib.types.submodule {
            options.bar = mkOption {
              type = types.str;
            };
          };
        };
        # Notice `_:`
        config.foo = _: {
          imports = [
            { bar = "bar"; }
          ];
        };
      }
    ];
  };
```
