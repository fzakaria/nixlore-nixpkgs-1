From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Wed, 06 Dec 2023 20:27:43 +0000
Message-ID: <272534.rc1417940934@nixpkgs.nixlore.dev>
In-Reply-To: <272534.patch.8ba76f8dd460@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.patch.8ba76f8dd460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1417940934
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -72,15 +74,75 @@ in {
> [...]
> +          type = types.bool;
> +          description = lib.mdDoc ''
> +            Enable default configs for PipeWire.
> +          '';
> +        };
> +        pipewire = mkOption {
> +          type = json.type;
> +          default = lib.importJSON "${pipewire-json-conf}/pipewire.conf";

I think you need some form of lib.recursiveUpdate here? Otherwise setting one of the sub-options seems to override all of the defaults i.e.:

```
nix-repl> :p (lib.evalModules { modules = [{options = { foo = lib.mkOption { type = json.type; def
ault = { a = 1; b = 2; };  };  };} { config.foo.b = 3; } ]; }).config
{ foo = { b = 3; }; }
```
... where

```
{ foo = { a = 1; b = 3; }; }
```
