From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Mon, 21 Jul 2025 00:58:09 +0000
Message-ID: <414658.c3094971753@nixpkgs.nixlore.dev>
In-Reply-To: <414658@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658#issuecomment-3094971753
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to make config.warnAliases default to false for normal nixpkgs but true for nixos, but i could not figure out how to set that default without it then ignoring whatever the user configures in their nixos config.

Wouldn't adding simple nixos module

```nix
{
  lib,
  ...
}:

{
  config.nixpkgs.config.warnAliases = lib.mkOptionDefault true;
}
````

work?
