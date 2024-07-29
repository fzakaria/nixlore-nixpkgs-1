From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 29 Jul 2024 06:44:13 +0000
Message-ID: <307683.rc1694666489@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1694666489
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "radiance";
> +  version = "5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "LBNL-ETA";
> +    repo = "radiance";
> +    rev = "refs/tags/rad5R4";

For easier future version updates let's use `version` to construct the `src.rev` as needed.
```suggestion
    rev = "refs/tags/rad${lib.versions.major}R${lib.versions.minor}";
```
