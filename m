From: "0xsimulacra" <0xsimulacra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: full line inference not working
Date: Wed, 20 May 2026 14:46:22 +0000
Message-ID: <399315.c4499562852@nixpkgs.nixlore.dev>
In-Reply-To: <399315@nixpkgs.nixlore.dev>
References: <399315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399315#issuecomment-4499562852
X-GitHub-Login: 0xsimulacra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue when using Codex inside Goland, it would say it is being installed then when I try to launch it will prompt with installing it again and again since it won't launch.

Enabling `nix-ld` with these packages solved the issue:

```    
# mostly needed for jetbrains to work with codex cuurently
nix-ld = {
  enable = true;
  libraries = with pkgs; [
    # Core C/C++ runtime
    glibc
    stdenv.cc.cc
  ];
};
```
