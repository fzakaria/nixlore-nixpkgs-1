From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Fri, 20 Jun 2025 22:21:11 +0000
Message-ID: <418219.c2993039069@nixpkgs.nixlore.dev>
In-Reply-To: <418219@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#issuecomment-2993039069
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Sorry for the confusion, closing the PR was an unintended consequence of some unrelated work in my nixpkgs fork.

I have now spend some time trying change this PR to resholve by reading the documentation and looking at the handful of packages in nixpkgs that currently use resholve.
Even though I am not 100% sure, since I'm fairly new to nixos, I think the syntax I used is correct but resholve fails to correctly evaluate an expression from the upstream project:

``` bash
error: builder for '/nix/store/q4nrz3yjj33gnnd6yc7w6xxdp91g6n08-podget-1.0.0.drv' failed with exit code 2;                                                                                                                                               
       last 15 log lines:                                                                                                                                                                                                                                
       > Running phase: unpackPhase                                                                                                                                                                                                                      
       > unpacking source archive /nix/store/fynd7i78zix8q8lhwh8ivcdnjgrxl4h3-podget-unresholved-1.0.0                                                                                                                                                   
       > source root is podget-unresholved-1.0.0                                                                                                                                                                                                         
       > Running phase: patchPhase                                                                                                                                                                                                                       
       > Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                                                                                                                                             
       > Running phase: installPhase                                                                                                                                                                                                                     
       > Running phase: fixupPhase                                                                                                                                                                                                                       
       > [resholve context] : invoking resholve with PWD=/nix/store/rpf1rwlj0ibvain0av5ijw6hlsiih8hh-podget-1.0.0                                                                                                                                        
       > [resholve context] RESHOLVE_LORE=/nix/store/4336gxnc1r11kk48c4npaqz5g0by28i2-more-binlore                                                                                                                                                       
       > [resholve context] RESHOLVE_INPUTS=/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin:/nix/store/c14zwgl8hf1wm0izij2i16xvk8ak70cy-findutils-4.10.0/bin:/nix/store/nv3y7zb1cwz1h9qy7nwz0s54j8dl1kqj-gawk-5.3.2/bin:/nix/store/mdmsnfcv
xyk5ynz7nx8nhss1wig0gljx-glibc-2.40-66-bin/bin:/nix/store/7fgfzah8fxybhnlxac35frlvyvljm0dn-wget-1.25.0/bin                  
       > [resholve context] RESHOLVE_INTERPRETER=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash           
       > [resholve context] /nix/store/1n25rhr7v8n5wbi6pi404054ba7dysaw-resholve-0.10.5/bin/resholve --overwrite bin/podget 
       >       if [[ "${!FILTER_ITEM}" =~ ^(.+[[:space:]]|[[:space:]]?)(ATOM_FILTER_TYPE=\"?)([^\" ]+).*$ ]]; then          
       >                                                                                           ^                        
       > /nix/store/rpf1rwlj0ibvain0av5ijw6hlsiih8hh-podget-1.0.0/bin/podget:1310: error: Expected ]]                       
       For full logs, run 'nix log /nix/store/q4nrz3yjj33gnnd6yc7w6xxdp91g6n08-podget-1.0.0.drv'.
````

I am a bit out of my depth now. Do you have any suggestions how to res(h)olve this?

You can check my current progress here -> https://github.com/NixOS/nixpkgs/compare/master...9R:nixpkgs:podget_resholve

I also tried to debug the issue by running resholve locally but stumbled because resholve is marked insecure since it depends on python27 (?!?). I then took a closer look at the resholve repo and noticed it hasn't been updated for over a year. Is this really best practice to package a shell script?
