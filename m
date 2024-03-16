From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] vesktop: update tsx dependency to ^4.6.1
Date: Sat, 16 Mar 2024 22:50:37 +0000
Message-ID: <295540.rc1527319254@nixpkgs.nixlore.dev>
In-Reply-To: <295540.rc1522775834@nixpkgs.nixlore.dev>
References: <295540@nixpkgs.nixlore.dev> <295540.rc1522775834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295540#discussion_r1527319254
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "Vencord";
>      repo = "Vesktop";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-Ot2O5J1wUZAWgdpJNaEUSwtbcNqDdGhzuCtx8Qg+4gg=";
> +    hash = "sha256-wGOyDGY0FpAVS5+MTiKrOpDyd13ng0RLGAENW5tXuR4=";
>    };

> We cannot use the hash for 0.4.3 here. I see two options:
> 
> * rolling back to 0.4.3. I don’t know whether this is possible or if there’re db migrations or something like that
> * updating to 1.5.0 (=backporting the unstable bump). I haven’t checked in detail yet if it’s applicable for backporting, but seems okay on first sight.

Updating to 1.x is a non-option because it is a breaking change that forces people to re-login into their accounts, and has incompatible config formats. (See #281669 for more info) TBH I'm not entirely sure why the version is at 0.4.4 in the first place and why it seemingly just disappeared upstream — I'll look at the PRs opened before and check out why

EDIT: It appears that a 0.4.4 did exist (#271725) but for some reason upstream doesn't have a tag for it now. I suspect the only reason why it still builds is that Hydra is caching the source for 0.4.4, which now doesn't exist — I don't really see any other option than just downgrading to 0.4.3
