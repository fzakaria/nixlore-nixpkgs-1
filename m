From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: "undefined variable" on build attempt
Date: Fri, 04 Jul 2025 00:34:21 +0000
Message-ID: <421981.c3034020445@nixpkgs.nixlore.dev>
In-Reply-To: <421981@nixpkgs.nixlore.dev>
References: <421981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421981#issuecomment-3034020445
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the commit of your nixpkgs? This command works for me:
> 
> NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/25.05#wemeet

I ran this command to get what I think you're asking me: 
```
$ jq -r '.nodes.nixpkgs.locked.rev' flake.lock

08f22084e6085d19bcfb4be30d1ca76ecb96fe54
```

If you're asking me something else, let me know. I have just run `nix flake update` then rebuilt and it has the same problem. 

This may also be useful: 
```
nix repl 'nixpkgs#'
Nix 2.28.4
Type :? for help.
Loading installable 'flake:nixpkgs#'...
Added 7 variables.
nix-repl> :lf nixpkgs
Added 15 variables.

nix-repl> lib.version
"25.11.19700101.dirty"
```

# Update
It's only an undefined variable on home-manager. When I install it with environment.systemPackages, it does not say `undefined variable`, so this is likely not the package's fault.
