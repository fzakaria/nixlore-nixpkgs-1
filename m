From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Thu, 09 Nov 2023 11:56:20 +0000
Message-ID: <264716.rc1387899550@nixpkgs.nixlore.dev>
In-Reply-To: <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1387899550
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    # Needed for setuptools-scm to detect version
> +    leaveDotGit = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools-scm
> +    git
> +  ];

```suggestion
  format = "other";

  src = fetchFromGitHub {
    owner = "will8211";
    repo = pname;
    rev = "65793c237553bf657af2f2248d2a2dc84169f5c4";
    hash = "sha256-MtHsoZvUpYPQ5O9CJC7TwcOQOT4ATfyNpoozWYSlI7Q=";
  };

 installPhase = ''
    runHook preInstall

    install -Dm755 ./unimatrix.py $out/bin/unimatrix

    runHook postInstall
  '';

  dontConfigure = true;
  dontBuild = true;
```
