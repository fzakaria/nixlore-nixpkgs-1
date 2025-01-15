From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: 2.15.0 -> 2.16.0
Date: Wed, 15 Jan 2025 14:25:28 +0000
Message-ID: <373763.rc1916748413@nixpkgs.nixlore.dev>
In-Reply-To: <373763.rc1916692913@nixpkgs.nixlore.dev>
References: <373763@nixpkgs.nixlore.dev> <373763.rc1916692913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373763#discussion_r1916748413
X-GitHub-Login: PerchunPak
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

Could you link some issue where this is discussed? Upstream might do some editional things before publishing, like in this case, changing version (which generates `cruft-0.0.0.dist-info` in $out here)

Anyway, changed to `fetchFromGitHub`.
