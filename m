From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Mon, 23 Dec 2024 09:02:07 +0000
Message-ID: <321484.rc1895495464@nixpkgs.nixlore.dev>
In-Reply-To: <321484.rc1895350012@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.rc1895350012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1895495464
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -55,7 +57,13 @@ let
>        inherit rev deepClone fetchSubmodules sparseCheckout; url = gitRepoUrl;
>      } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
>      else {
> -      url = "${baseUrl}/archive/${rev}.tar.gz";

Correct, although I would be very surprised if there is a different rate limit applied to this new URL than to the previous one.
