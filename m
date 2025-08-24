From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: preserve runtime directory
Date: Sun, 24 Aug 2025 16:25:42 +0000
Message-ID: <407068.c3218219598@nixpkgs.nixlore.dev>
In-Reply-To: <407068@nixpkgs.nixlore.dev>
References: <407068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-3218219598
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other services in nixpkgs that support dedicated `RuntimeDirectory` per unit:
https://github.com/NixOS/nixpkgs/blob/c6b95499831f4392da8ba2594238c5b4a7586b30/nixos/modules/services/hardware/kanata.nix#L134

What do you think about replacing the current `RuntimeDirectory` by inferring it from `BIND` and `METRICS_BIND`.
This may be not be as robust as it needs to be but the following should work:
```nix

nix-repl> lib.unique (lib.map (p: lib.removePrefix "/run/" (builtins.dirOf p)) (lib.filter (lib.hasPrefix "/run") ["/run/anubis/<instance 1>/
anubis.sock" "/run/anubis/<instance 1>/anubis.metrics.sock"]))
[ "anubis/<instance 1>" ]
```
I believe this is a non breaking change: all users using unix socket for `BIND` and `METRICS_BIND` must use `/run/anubis/...`.
The change suggested above would lead to `["anubis"]`, which is exactly what we have at the moment:
```nix
nix-repl> lib.unique (lib.map (p: lib.removePrefix "/run/" (builtins.dirOf p)) (lib.filter (lib.hasPrefix "/run") ["/run/anubis/anubis.sock" 
"/run/anubis/anubis.metrics.sock"]))                           
[ "anubis" ]
```
Edit: happy to push the change if we agree on it, let me know what you think.

See https://github.com/NixOS/nixpkgs/compare/master...godelized:nixpkgs:services/anubis/runtime-directory
