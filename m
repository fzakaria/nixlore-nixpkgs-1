From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.isNixos
Date: Sun, 11 Aug 2024 19:58:25 +0000
Message-ID: <333977.c2282871971@nixpkgs.nixlore.dev>
In-Reply-To: <333977@nixpkgs.nixlore.dev>
References: <333977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333977#issuecomment-2282871971
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are some modules that are used or work only on certain platforms.

Not sure if you meant _modules_ here, but if you do, you can declare a module [class](https://nixos.org/manual/nixpkgs/stable/index.html#module-system-lib-evalModules-param-class) as follows:
```nix
{
  _class = "nixos";
  options = <...>;
  config = <...>;
}
```
If you meant packages (perhaps because you mentioned `stdenv.isLinux`): it's generally regarded as a good thing that the same package set runs on NixOS as well as on Debian, Fedora, etc.
If we were to add a Nixpkgs `config` item to distinguish NixOS, we'd have to give up on this property, and potentially increase the number of hydra.nixos.org builds significantly to build separate variations for NixOS vs other distros.
