From: "mattangus" <mattangus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Mon, 17 Feb 2025 03:10:48 +0000
Message-ID: <382169.c2661865317@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2661865317
X-GitHub-Login: mattangus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get your overlay to work with a teak to formatting:
```
(self: super: {
      cudaPackages = super.cudaPackages // {
        tensorrt_10_3 = super.cudaPackages.tensorrt_10_3.overrideAttrs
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
