From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 24 Jul 2024 20:20:24 +0000
Message-ID: <314440.c2248830517@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2248830517
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpc, I'm sorry this bug made you loose your time.
Both `path` and `str` types should have worked because `services.radicle` currently uses:
```
"${if isPath cfg.publicKeyFile then cfg.publicKeyFile else pkgs.writeText "radicle.pub" cfg.publicKeyFile}:${env.RAD_HOME}/keys/radicle.pub"
```
But using `isPath` is wrong here, because it does not consider `"/run/secrets/radicle/seednode-pub"` as a path:
```console
$ nix repl
nix-repl> builtins.isPath "/run/secrets/radicle/seednode-pub"
false
nix-repl> builtins.isPath /run/secrets/radicle/seednode-pub  
true
```

Instead, `types.path.check` should have been used to also consider as a path any string prefixed by "/":
```
check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
```

See https://github.com/NixOS/nixpkgs/pull/329731 for a fix.
