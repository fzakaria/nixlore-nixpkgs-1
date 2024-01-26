From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 10:15:37 +0000
Message-ID: <283768.rc1467458374@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1467348960@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1467348960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467458374
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker/package.nix b/pkgs/by-name/ne/netmaker/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +buildGoModule rec {
> +  pname = "netmaker";
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=develop" ]; };
> +  version = "unstable-2024-01-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "nazarewk";

I'm really not sure what's the best practice about this within the nixpkgs, so we will need to discuss with someone more involved.
