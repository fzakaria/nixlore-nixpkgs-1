From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Tue, 30 Apr 2024 20:52:00 +0000
Message-ID: <307683.rc1585513133@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1585513133
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "radiance";
> +  version = "5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "LBNL-ETA";
> +    repo = pname;
> +    rev = "3be7601c";

❓ According to the upstream releases version "5.4" is tagged as [`rad5R4`](https://github.com/LBNL-ETA/Radiance/releases/tag/rad5R4) pointing to commit [`4ee32974`](https://github.com/LBNL-ETA/Radiance/commit/4ee32974b15851bd7f2cfc45153d5ddc9a75f324) released on 2023-11-05
The commit [`3be7601c`](https://github.com/LBNL-ETA/Radiance/commit/3be7601c) used in this package was created 2 weeks ago. What was the motivation to use that commit rather than the official release tag?

```suggestion
    rev = "rad5R4";
```
