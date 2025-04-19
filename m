From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 21:40:47 +0000
Message-ID: <400088.rc2051585795@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051585795
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "chasemapper";
> +  version = "1.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "projecthorus";
> +    repo = "chasemapper";
> +    rev = "v${version}";

finalAttrs is generally preferred
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "chasemapper";
  version = "1.5.3";

  src = fetchFromGitHub {
    owner = "projecthorus";
    repo = "chasemapper";
    rev = "v${finalAttrs.version}";
```
