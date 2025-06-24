From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: install languageserver correctly
Date: Tue, 24 Jun 2025 20:29:51 +0000
Message-ID: <419610.c3001775369@nixpkgs.nixlore.dev>
In-Reply-To: <419610@nixpkgs.nixlore.dev>
References: <419610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419610#issuecomment-3001775369
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Double quotes are used a couple of times in the line I added, but they are correct both times. 

How can it be correct when `vscode-extensions."redditosupport.r"` is different from `vscode-extensions.redditosupport.r` ?

```
nix-repl> legacyPackages.x86_64-linux.vscode-extensions.reditorsupport.r == legacyPackages.x86_64-linux.vscode-extensions."reditorsupport.r" 
error:
       … while evaluating the attribute 'x86_64-linux.vscode-extensions."reditorsupport.r"'
         at /nix/store/h87bszgip3bxv9yxkv07213cf0kgjc23-source/pkgs/top-level/all-packages.nix:14233:3:
        14232|
        14233|   vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
             |   ^
        14234|

       error: attribute '"reditorsupport.r"' missing
       at «string»:1:67:
            1| legacyPackages.x86_64-linux.vscode-extensions.reditorsupport.r == legacyPackages.x86_64-linux.vscode-extensions."reditorsupport.r"
             |                                                                   ^
       Did you mean reditorsupport?
```
