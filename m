From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dxpy: init at 0.379.0
Date: Tue, 04 Jun 2024 16:11:47 +0000
Message-ID: <317131.rc1626282810@nixpkgs.nixlore.dev>
In-Reply-To: <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev> <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131#discussion_r1626282810
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = "${fetchgit {
> +    url = "https://github.com/dnanexus/dx-toolkit.git";
> +    rev = "v0.377.0";
> +    hash = "sha256-xcUSl5C9XKFc0TQh7wJPeTP7syZCwU5BWo55mtSBdN0=";
> +  }}/src/python";

```suggestion
  src = fetchFromGitHub {
    owner = "dnanexus";
    repo = "dx-toolkit";
    rev = "v${version}";
    hash = "sha256-xcUSl5C9XKFc0TQh7wJPeTP7syZCwU5BWo55mtSBdN0=";
  };
  
  sourceRoot = "${src.name}/src/python";
```

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#sourceroot-var-stdenv-sourceroot
