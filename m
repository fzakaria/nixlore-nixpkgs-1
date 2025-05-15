From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beets: 2.3.0 -> 2.3.1
Date: Thu, 15 May 2025 09:06:10 +0000
Message-ID: <407003.rc2090673110@nixpkgs.nixlore.dev>
In-Reply-To: <407003.rc2089201234@nixpkgs.nixlore.dev>
References: <407003@nixpkgs.nixlore.dev> <407003.rc2089201234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407003#discussion_r2090673110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -31,25 +31,25 @@ lib.makeExtensible (
> [...]
>          owner = "beetbox";
>          repo = "beets";
> -        rev = "250b0da900c095a09bedc1a0717381010c01a3c6";
> -        hash = "sha256-mH3m2O+q5Ys9DJD3ulmhViyf/VPEpHevjmNerVe327s=";
> +        rev = "d487d675b9115672c484eab8a6729b1f0fd24b68";
> +        hash = "sha256-INxL2XDn8kwRYYcZATv/NdLmAtfQvxVDWKB1OYo8dxY=";
>        };
>      };

> > I did this because at the moment there is not even a single commit past the `v2.3.1` tag :). Would you have liked the `version` attribute to be `2.3.1-unstable-2025-14-05`? That'd be a bit odd too IMO but I don't mind that much.
> 
> Ah, my bad for not being clear enough. I was referring to the fact that it's an alias to `beets-stable`, so it could as well be `beets-unstable = beets-stable;`. That way it would be clear that both versions are exactly the same, but as mentioned: I don't mind if stays the way it is if _you_ prefer that.

Hmm OK I see. This makes me wonder whether we can keep only 1 attribute, perhaps even inside a warning alias. In the past we added the `beets-unstable` derivation because upstream had lots of changes committed to their `main` branch but from some reason did not release them and people wanted all the bugs etc to be fixed, in the price of small incompatibility and perhaps instability. However, perhaps this is not the case nowadays?

If we'd decide to keep the unstable derivation, I'd argue that the changes as they are now are better because the Git log is consistent, and it won't be tedious to rewrite in the future the `fetchFromGitHub` etc. EDIT: Also, it is clear that the versions are the same from looking at the `version` attribute, which doesn't contain the `-unstable-...` suffix. This is also much more apparent, both when looking at the Nix attributes, and the derivation path.
