From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 05 Apr 2025 22:49:00 +0000
Message-ID: <287923.c2781122089@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2781122089
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MOZGIII try defining settings in multiple modules. with `unspecified` half your settings will silently disappear.

```
nix-repl> :p (lib.evalModules { modules = [ { options.a = lib.mkOption { type = lib.types.unspecified; }; config.a = { x.e = 1; }; } { config.a.x.d = 2; } ]; }).config 
{
  a = {
    x = { e = 1; };
  };
}

nix-repl> :p (lib.evalModules { modules = [ { options.a = lib.mkOption { type = lib.types.anything; }; config.a = { x.e = 1; }; } { config.a.x.d = 2; } ]; }).config    
{
  a = {
    x = {
      d = 2;
      e = 1;
    };
  };
}
```

even `anything` would be more acceptable here, but `unspecified` is definitely incorrect.
