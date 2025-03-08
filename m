From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2-proxy: fix tests on go 1.24, go back to go 1.24
Date: Sat, 08 Mar 2025 03:09:25 +0000
Message-ID: <387996.rc1985959584@nixpkgs.nixlore.dev>
In-Reply-To: <387996.rc1985783992@nixpkgs.nixlore.dev>
References: <387996@nixpkgs.nixlore.dev> <387996.rc1985783992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387996#discussion_r1985959584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
> @@ -16,6 +15,10 @@ buildGo123Module rec {
>      rev = "v${version}";
>    };
>  
> +  patches = [
> +    ./fix-tests-go-1.24.diff

No and I won't because it is not downwards compatible and upstream hasn't updated their go version, yet. They will notice when they update that and either do the same or change the code to errors.Is() or so.
