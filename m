From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added candy-icons icon package
Date: Sun, 29 Oct 2023 18:24:03 +0000
Message-ID: <264047.rc1375490566@nixpkgs.nixlore.dev>
In-Reply-To: <264047.r1703017328@nixpkgs.nixlore.dev>
References: <264047@nixpkgs.nixlore.dev> <264047.r1703017328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264047#discussion_r1375490566
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ pkgs.gtk3 ];
> +
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/EliverLara/candy-icons/archive/37b4566b4bfcdad99131a236ef1fc74db89a302e.zip";
> +    sha256 = "fgey2MduS9alUKiFhZr6KTKhYa68zh6LzEIcg/amrOo=";
> +  };
> +
> +  dontUnpack = true;

Let's use `fetchzip` to fix this stuff for us automatically. Also, SRI hashes using the `hash` attribute is the norm these days.

```suggestion
  src = fetchzip {
    url = "https://github.com/EliverLara/candy-icons/archive/37b4566b4bfcdad99131a236ef1fc74db89a302e.zip";
    hash = "sha256-fgey2MduS9alUKiFhZr6KTKhYa68zh6LzEIcg/amrOo=";
  };
```
