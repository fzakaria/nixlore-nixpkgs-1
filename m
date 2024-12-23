From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Mon, 23 Dec 2024 07:24:03 +0000
Message-ID: <321484.rc1895350012@nixpkgs.nixlore.dev>
In-Reply-To: <321484.patch.42574f52056f@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.patch.42574f52056f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1895350012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -55,7 +57,13 @@ let
>        inherit rev deepClone fetchSubmodules sparseCheckout; url = gitRepoUrl;
>      } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
>      else {
> -      url = "${baseUrl}/archive/${rev}.tar.gz";

This means the api endpoint would be always used, even if no token is provided. Correct?
Would this not mean that public CI that does not access private repositories and therefore has no token would, run into API limits?
