From: "spitulax" <spitulax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brave: fix overriding and update 1.64.116 -> 1.64.122
Date: Sun, 14 Apr 2024 06:42:45 +0000
Message-ID: <303570.c2053933720@nixpkgs.nixlore.dev>
In-Reply-To: <303570@nixpkgs.nixlore.dev>
References: <303570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303570#issuecomment-2053933720
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, sorry to butt in, but how should something like `commandLineArgs` be applied after this change? Before I had:
> ```nix
>   brave = (pkgs.brave.override {
>     commandLineArgs = [ "--force-device-scale-factor=1.5" ];
>   });
> ```
> but now this fails to build. Sorry for the noobie question!
> 
> EDIT: Something like the following will build, but not apply the actual options:
> ```nix
>   brave = (pkgs.brave.overrideAttrs (oldAttrs: {
>     commandLineArgs = [ "--force-device-scale-factor=1.5" ];
>   }));
> ```

That is the problem this PR should fix, but this PR has not been merged to nixpkgs-unstable and nixos-unstable as seen in https://nixpk.gs/pr-tracker.html?pr=303570. If you're using those branches you might want to override brave with the package from the master branch until this gets merged to the other branches.
