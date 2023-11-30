From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: finalAttrs.doCheck -> finalAttrs.finalPackage.doCheck
Date: Thu, 30 Nov 2023 21:28:56 +0000
Message-ID: <271241.c1834589317@nixpkgs.nixlore.dev>
In-Reply-To: <271241@nixpkgs.nixlore.dev>
References: <271241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1834589317
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will respect `doCheck = false;` overrides



Doesn't it already?

```
nix-repl> hello.doCheck                                      
true

nix-repl> (hello.overrideAttrs { doCheck = true; }).doCheck
true

nix-repl> (hello.overrideAttrs { doCheck = false; }).doCheck
false

nix-repl> hello                                    
«derivation /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-hello-2.12.1.drv»

nix-repl> hello.overrideAttrs { doCheck = true; }            
«derivation /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-hello-2.12.1.drv»

nix-repl> hello.overrideAttrs { doCheck = false; }
«derivation /nix/store/6n4az7cnydvgj1ixk4bmg50vx7nih3xm-hello-2.12.1.drv»


```

Fwiw, it wouldn't work with [cleanAttrs](https://github.com/NixOS/nixpkgs/pull/217243) when going through `finalPackage`.
Also theoretically you could "fake it" with `passthru` then.
