From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-03-14
Date: Fri, 14 Mar 2025 16:22:56 +0000
Message-ID: <389851.c2725172060@nixpkgs.nixlore.dev>
In-Reply-To: <389851@nixpkgs.nixlore.dev>
References: <389851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389851#issuecomment-2725172060
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to apply this with overlay
> 
> but it has no effect... How should I apply this?

Could add branch as an input to flake and overlay luaPackages from that input, or `--override-input nixpkgs github:khaneliman/nixpkgs/lua` or something

My neovim flake just always inherits from master and when I want to test I override that input 

```nix
{ flake }:
_final: super: {
  inherit (flake.inputs.nixpkgs-master.legacyPackages.${super.stdenv.system})
    luaPackages
    vimPlugins
    ;
}
```

Would be nice if we just created a orgmode test case :P
