From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 01:48:45 +0000
Message-ID: <370432.rc1901413464@nixpkgs.nixlore.dev>
In-Reply-To: <370432.rc1901408484@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev> <370432.rc1901408484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#discussion_r1901413464
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -121,6 +122,6 @@ stdenvNoCC.mkDerivation {
>    passthru = {
>      gitRepoUrl = url;
>      inherit tag;
> -  };
> +  } // passthru;

My personal opinion is this: if the consumer sets a value, it should be set or respected in some way (e.g. override default value, append to a default list, etc.). A NOOP is much more surprising than a broken package.
