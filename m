From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Wed, 06 Dec 2023 06:37:05 +0000
Message-ID: <271076.rc1416739720@nixpkgs.nixlore.dev>
In-Reply-To: <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1416739720
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rev = version;
> +    hash = "sha256-wiCKmS+GlrYV2/6TEdXUbmWIMWU4hyzswFJZR9EOWxc=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "--cov=fpdf --cov-report=xml" ""
> +  '';

```suggestion
  '';
  
  nativeBuildInputs = [
    setuptools
  ];
```
It looks like some of the dependencies propagate setuptools, but we need to add it to nativeBuildInputs as well explicitly.

Besides this, LGTM.
