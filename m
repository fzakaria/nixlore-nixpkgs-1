From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Mon, 27 May 2024 07:31:20 +0000
Message-ID: <314775.rc1615600115@nixpkgs.nixlore.dev>
In-Reply-To: <314775.rc1615514570@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.rc1615514570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1615600115
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -1,41 +1,44 @@
> [...]
>  in
>  buildNpmPackage' rec {
>    pname = "jellyfin-web";
> -  version = "10.9.2";
> +  version = "10.9.3";
>  
> -  src = fetchFromGitHub {
> +  # nixpkgs-update: no auto update

It seems to be protocol to not let `nixpkgs-update` auto-update packages that should have the same version as its accompanying package. In this case, `no auto update` should help prevent it from getting out of sync with `jellyfin`. I think this may be the best option, unless there's a way for `nixpkgs-update` to couple two packages that should be updated together in one commit.
