From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Mon, 02 Sep 2024 09:32:33 +0000
Message-ID: <336558.rc1740612039@nixpkgs.nixlore.dev>
In-Reply-To: <336558.patch.1ab344b7e55a@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.patch.1ab344b7e55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1740612039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "carvel-dev";
> +    repo = "imgpkg";
> +    rev = "v${version}";
> +    hash = "sha256-n8v27FpFpx0PBu/cCHgq128+fAjSGTEdLCG/g7MHCVg";
> +  };
> +in
> +buildGoModule {
> +  inherit pname version src;

```suggestion
buildGoModule rec {
  pname = "imgpkg";
  version = "0.42.1";

  src = fetchFromGitHub {
    owner = "carvel-dev";
    repo = "imgpkg";
    rev = "v${version}";
    hash = "sha256-n8v27FpFpx0PBu/cCHgq128+fAjSGTEdLCG/g7MHCVg";
  };
```
