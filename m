From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: fix incorrect hash
Date: Fri, 10 May 2024 21:47:50 +0000
Message-ID: <310416.c2105309583@nixpkgs.nixlore.dev>
In-Reply-To: <310416@nixpkgs.nixlore.dev>
References: <310416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310416#issuecomment-2105309583
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i get different hash yet again
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/d4xkbcflm2clw4nl4ix60c4lhka5hz9x-frostwire-desktop-deps-6.6.7-build-529.drv':
>          specified: sha256-T3XYnTboPzq2KoR6H4yZj0ZrTZImptz7XhzfyIOlP/E=
>             got:    sha256-VtmgU3IBDet6xVZMJutOEV8YRN1xK9HBaxh3cNbF854=
> ```

Yeah I think Gradle just isn't reproducible enough sadly. I saw some other packages that use Gradle to generate a FOD and there's... [a *lot* of hacks involved](https://github.com/NixOS/nixpkgs/blob/075849637086d5e68302705ae44a3d985044938f/pkgs/applications/networking/instant-messengers/signald/default.nix#L41-L84). Maybe the root cause of the hash mismatches is simply that the build process is not reliable
