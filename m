From: "celesrenata" <celesrenata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Wed, 26 Feb 2025 04:30:08 +0000
Message-ID: <382169.c2683866994@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2683866994
X-GitHub-Login: celesrenata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to get your overlay to work with a teak to formatting:
> 
> ```
> (self: super: {
>       cudaPackages = super.cudaPackages // {
>         tensorrt_10_3 = super.cudaPackages.tensorrt_10_3.overrideAttrs
>           (oldAttrs: rec {
>             dontCheckForBrokenSymlinks = true;
>             outputs = [ "out" ];
>             fixupPhase = ''
>               ${
>                 oldAttrs.fixupPhase or ""
>               } # Remove broken symlinks in the main output
>                find $out -type l ! -exec test -e \{} \; -delete || true'';
>           });
>       };
>     })
> ```

Retweak:

```nix
 (self: super: {
       cudaPackages = super.cudaPackages // {
         tensorrt = super.cudaPackages.tensorrt_10_3.overrideAttrs
           (oldAttrs: rec {
             dontCheckForBrokenSymlinks = true;
             outputs = [ "out" ];
             fixupPhase = ''
               ${
                 oldAttrs.fixupPhase or ""
               } # Remove broken symlinks in the main output
                find $out -type l ! -exec test -e \{} \; -delete || true'';
           });
       };
     })
```
