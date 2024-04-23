From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix requires specific order in configuration
Date: Tue, 23 Apr 2024 22:28:35 +0000
Message-ID: <306392.c2073577673@nixpkgs.nixlore.dev>
In-Reply-To: <306392@nixpkgs.nixlore.dev>
References: <306392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306392#issuecomment-2073577673
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not really related to nixpkgs or nixos, that's just how nix (the language) is designed.

```
nix-repl> :p { a.b.c = 1; a = { b.d = 2; }; }
error: attribute 'b' already defined at «string»:1:20
       at «string»:1:3:
            1| { a.b.c = 1; a = { b.d = 2; }; }
             |   ^
```

The simplest way to handle this is to either separate them into multiple files, or stick them in one bigger enclosing block:

```
nix-repl> :p { a.b = { c = 1; d = 2; }; }
{
  a = {
    b = {
      c = 1;
      d = 2;
    };
  };
}
```
