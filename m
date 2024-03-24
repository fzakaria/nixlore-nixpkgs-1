From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 21:35:43 +0000
Message-ID: <298737.rc1536916182@nixpkgs.nixlore.dev>
In-Reply-To: <298737.patch.43310164e47b@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.patch.43310164e47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1536916182
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -41,6 +41,13 @@ buildGo121Module {
>      ${skipTest 1 "TestOpensslCompatible" "scion-pki/trcs/sign_test.go"}
>    '';
>  
> +  postInstall = ''
> +    ln -s $out/bin/dispatcher $out/bin/scion-dispatcher
> +    ln -s $out/bin/router $out/bin/scion-router
> +    ln -s $out/bin/control $out/bin/scion-control
> +    ln -s $out/bin/daemon $out/bin/scion-daemon

These original names look way too generic. Are they even meant to be put onto `PATH`? Should we hide them?
