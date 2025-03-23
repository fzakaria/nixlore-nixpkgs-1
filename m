From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: fix session termination bug
Date: Sun, 23 Mar 2025 08:47:39 +0000
Message-ID: <392258.rc2009050498@nixpkgs.nixlore.dev>
In-Reply-To: <392258.patch.1de35b7af080@nixpkgs.nixlore.dev>
References: <392258@nixpkgs.nixlore.dev> <392258.patch.1de35b7af080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392258#discussion_r2009050498
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -22,6 +23,7 @@ let
>  in
>  buildGoModule rec {
>    inherit
> +    env

Instead of defining `env` in `sources.nix` (which only contains the sources meta-data: name, version, hashes), I think it would be better and simpler to set it directly here:
```nix
buildGoModule rec {
  # ...
  env.GOEXPERIMENT = "nosynchashtriemap";
  # ...
}
```
