From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodeinfo: init at 0.3.2
Date: Sat, 27 Apr 2024 05:14:05 +0000
Message-ID: <307090.c2080367433@nixpkgs.nixlore.dev>
In-Reply-To: <307090@nixpkgs.nixlore.dev>
References: <307090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307090#issuecomment-2080367433
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails:
```
nix-repl> :b nodeinfo
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nodeinfo-0.3.2'
         whose name attribute is located at /home/user/.cache/nixpkgs-review/pr-307090-3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'configurePhase' of derivation 'nodeinfo-0.3.2'

         at /home/user/.cache/nixpkgs-review/pr-307090-3/nixpkgs/pkgs/build-support/go/module.nix:173:5:

          172|
          173|     configurePhase = args.configurePhase or (''
             |     ^
          174|       runHook preConfigure

       error: buildGoModule: vendorHash is missing
```
