From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Fri, 02 May 2025 07:06:41 +0000
Message-ID: <402079.c2846520987@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2846520987
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied workround (globally used newer  version of nodejs as default nodejs package ) by using overlays in my config:
```nix
         modules = [
           {
              nixpkgs.overlays = [
                (self: super: {
                  #nixfmt-latest = nixfmt.packages."x86_64-darwin".nixfmt;
                  nodejs = super.nodejs_22;
                })
              ];
           }

           ./configuration.nix
           ...
         ]      
```
