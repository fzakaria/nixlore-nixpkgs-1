From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix NVENC
Date: Wed, 19 Feb 2025 20:30:58 +0000
Message-ID: <383402.c2669693775@nixpkgs.nixlore.dev>
In-Reply-To: <383402@nixpkgs.nixlore.dev>
References: <383402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383402#issuecomment-2669693775
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated again. Removed redundant `lib` in `optional`. 

> can confirm this fixes the issue, I added your fork as a flake input and enabled cuda support by setting it like so in home-manager:
> 
> ```nix
> programs.obs-studio.package = inputs.nixpkgs-obs-nvenc.legacyPackages.${pkgs.system}.obs-studio.override {
>     cudaSupport = true;
> };
> ```
> 
> nvenc is available again :)

There is also `nixpkgs.config.cudaSupport = true;` just in case.
