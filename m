From: "jhargraveiii" <jhargraveiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Wed, 26 Feb 2025 18:33:08 +0000
Message-ID: <382169.c2685872195@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2685872195
X-GitHub-Login: jhargraveiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working!!! I had to specify the exact cuda version as well. I think the bug should stay open until the tensorrt package can eliminate the dead sym links. But grateful to have a workaround thank you!

```
(self: super: {
      cudaPackages_12_4 = super.cudaPackages_12_4 // {
        tensorrt = super.cudaPackages_12_4.tensorrt_10_3.overrideAttrs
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
```
