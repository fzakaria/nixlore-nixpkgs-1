From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: 2.15.0 -> 2.16.0
Date: Wed, 15 Jan 2025 14:31:49 +0000
Message-ID: <373763.rc1916759301@nixpkgs.nixlore.dev>
In-Reply-To: <373763.rc1916692913@nixpkgs.nixlore.dev>
References: <373763@nixpkgs.nixlore.dev> <373763.rc1916692913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373763#discussion_r1916759301
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruft/package.nix b/pkgs/by-name/cr/cruft/package.nix
> @@ -1,34 +1,35 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> -    owner = "cruft";
> -    repo = "cruft";
> -    rev = version;
> -    hash = "sha256-qIVyNMoI3LsoOV/6XPa60Y1vTRvkezesF7wF9WVSLGk=";
> +  src = fetchPypi {

I'm not aware of prior discussions of this on nixpkgs side, but I once consulted a debian developer on this matter who said fetching the "original" source code is always preferred. If some required files are generated during the release process (that they are present in the pypi archives but not the git repo), we should reproduce the process in nixpkgs, instead of relying on the release tarball. If you are aware of the xz backdoor incident, the benefit of doing this should be pretty obvious.
