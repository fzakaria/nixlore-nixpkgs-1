From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: respect NETRC
Date: Fri, 10 Nov 2023 20:06:24 +0000
Message-ID: <266723.rc1389864589@nixpkgs.nixlore.dev>
In-Reply-To: <266723.patch.f408a19fdcc3@nixpkgs.nixlore.dev>
References: <266723@nixpkgs.nixlore.dev> <266723.patch.f408a19fdcc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266723#discussion_r1389864589
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -90,6 +90,7 @@ stdenvNoCC.mkDerivation {
>      ${netrcPhase}
>      # required that git uses the netrc file
>      mv {,.}netrc
> +    export NETRC=$PWD/.netrc

I think this is technically not needed because `$HOME/.netrc` will be used by default, but it seems better to be explicit.
