From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Sat, 22 Feb 2025 17:06:57 +0000
Message-ID: <383648.rc1966558711@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965529165@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965529165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1966558711
X-GitHub-Login: doronbehar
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

> Is that already enough to make nix-update work? I didn't see any updates before.

`nix-update` is a tool meant for maintainers, whereas the [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update) bot is also working well for simple enough packages where increasing the version and replacing the hash is all needed for updating a package. I don't know enough about it, but the mechanism used by these tools to replace the old version and hash attributes is what requires their location in the expression to be in a typical location.
