From: "wezzle" <wezzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Fri, 02 May 2025 09:14:25 +0000
Message-ID: <402079.c2846741344@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2846741344
X-GitHub-Login: wezzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applied workround (globally used newer version of nodejs as default nodejs package ) by using overlays in my config:
> 
>          modules = [
>            {
>               nixpkgs.overlays = [
>                 (self: super: {
>                   #nixfmt-latest = nixfmt.packages."x86_64-darwin".nixfmt;
>                   nodejs = super.nodejs_22;
>                 })
>               ];
>            }
> 
>            ./configuration.nix
>            ...
>          ]

You might need to add:
```
nodejs-slim = super.nodejs-slim_22;
```

Depending on what packages you have installed. Some seem to be dependent on `nodejs-slim`
