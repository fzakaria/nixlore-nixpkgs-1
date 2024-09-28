From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splitcode: init at 0.30.0
Date: Sat, 28 Sep 2024 17:44:19 +0000
Message-ID: <345111.rc1779723533@nixpkgs.nixlore.dev>
In-Reply-To: <345111.patch.42bc59498d6a@nixpkgs.nixlore.dev>
References: <345111@nixpkgs.nixlore.dev> <345111.patch.42bc59498d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345111#discussion_r1779723533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = true;
> +  checkPhase = ''
> +    mkdir func_tests
> +    cp $src/func_tests/* ./func_tests/
> +    bash ./func_tests/runtests.sh
> +  '';

```suggestion
  inherit version;

  src = fetchFromGitHub {
    owner = "pachterlab";
    repo = "splitcode";
    rev = "v${version}";
    hash = "sha256-g38pJFP9uA2P5ktogAPXKgPtsEJn5vtnK5HClqqezmg=";
  };

  patches = [ ./add-stdint.patch ];

  nativeBuildInputs = [ cmake ];

  buildInputs = [
    libcxx
    zlib
  ];

  doCheck = true;
  checkPhase = ''
    mkdir func_tests
    cp $src/func_tests/* ./func_tests/
    bash ./func_tests/runtests.sh
  '';
```
