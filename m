From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Fri, 21 Feb 2025 14:55:46 +0000
Message-ID: <383648.rc1965623420@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965529165@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965529165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1965623420
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -44,74 +39,69 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "gitpod-io";
>      repo = "openvscode-server";
> -    rev = "openvscode-server-v${finalAttrs.version}";
> -    hash = "sha256-Yc16L13Z8AmsGoSFbvy+4+KBdHxvqLMwZLeU2/dAQVU=";
> +    rev = "openvscode-server-v${version}";
> +    inherit hash;

Is that already enough to make nix-update work? I didn't see any updates before.

In any case, I reverted the position of version and hashes, since I had only moved it up, because I couldn't use `finalAttrs` with `buildNpmPackage`, which I ended up not using after all.
