From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qwerty-fr: init at 0.7.3
Date: Fri, 05 Jul 2024 08:53:06 +0000
Message-ID: <313260.rc1666534788@nixpkgs.nixlore.dev>
In-Reply-To: <313260.rc1614242188@nixpkgs.nixlore.dev>
References: <313260@nixpkgs.nixlore.dev> <313260.rc1614242188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313260#discussion_r1666534788
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "qwerty-fr";
> +  version = "0.7.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/qwerty-fr/qwerty-fr/releases/download/v${version}/qwerty-fr_${version}_linux.zip";
> +    sha256 = "0csxzs2gk8l4y5ii1pgad8zxr9m9mfrl9nblywymg01qw74gpvnm";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "qwerty-fr";
    repo = "qwerty-fr";
    rev = "refs/tags/v${finalAttrs.version}";
    sha256 = "sha256-BZLp5Tw1BH/m1wHYAUbfP86uZ6poAjD2D/uvl2ajmi0=";
  };
```
