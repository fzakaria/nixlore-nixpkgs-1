From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm-go: init at 0.16.0
Date: Sun, 25 Feb 2024 17:21:35 +0000
Message-ID: <291216.rc1501862611@nixpkgs.nixlore.dev>
In-Reply-To: <291216.patch.3b0e6fce08a4@nixpkgs.nixlore.dev>
References: <291216@nixpkgs.nixlore.dev> <291216.patch.3b0e6fce08a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291216#discussion_r1501862611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fm-go/package.nix b/pkgs/by-name/fm/fm-go/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "fm";
> +    rev = "v${version}";
> +    hash = "sha256-wiACaszbkO9jBYmIfeQpcx984RY41Emyu911nkJxUFY=";
> +  };
> +  vendorHash = "sha256-AfRGoKiVZGVIbsDj5pV1zCkp2FpcfWKS0t+cTU51RRc=";
> +in
> +buildGoModule {
> +  inherit pname version src vendorHash;

```suggestion
buildGoModule rec {
  pname = "fm";
  version = "0.16.0";

  src = fetchFromGitHub {
    owner = "mistakenelf";
    repo = "fm";
    rev = "v${version}";
    hash = "sha256-wiACaszbkO9jBYmIfeQpcx984RY41Emyu911nkJxUFY=";
  };

  vendorHash = "sha256-AfRGoKiVZGVIbsDj5pV1zCkp2FpcfWKS0t+cTU51RRc=";
```
