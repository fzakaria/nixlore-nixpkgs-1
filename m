From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: passthru owner and repo
Date: Mon, 27 Nov 2023 15:28:53 +0000
Message-ID: <270393.rc1406336392@nixpkgs.nixlore.dev>
In-Reply-To: <270393.patch.3a55403cf4cf@nixpkgs.nixlore.dev>
References: <270393@nixpkgs.nixlore.dev> <270393.patch.3a55403cf4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270393#discussion_r1406336392
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -30,5 +30,5 @@ let
>    }) // passthruAttrs // { inherit name; };
>  in
>  
> -fetcher fetcherArgs // { meta.homepage = "${protocol}://${domain}/${slug}/"; inherit rev; }

Seems like `fetchFromGitHub` also doesn't put these in `passthru`, and whether that is the correct way is not easy to determine. This change will affect the environ of the FOD fetcher.
