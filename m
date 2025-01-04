From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Sat, 04 Jan 2025 03:46:55 +0000
Message-ID: <370432.rc1902279093@nixpkgs.nixlore.dev>
In-Reply-To: <370432.rc1901408484@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev> <370432.rc1901408484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#discussion_r1902279093
X-GitHub-Login: pbsds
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

`gitRepoUrl` is IIRC used in nix-update, but i believe you should be allowed to clobber it if you really want to.
