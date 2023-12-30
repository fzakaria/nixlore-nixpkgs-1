From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: 2.4.1 -> 2.5.3
Date: Sat, 30 Dec 2023 11:28:38 +0000
Message-ID: <277687.rc1438565338@nixpkgs.nixlore.dev>
In-Reply-To: <277687.patch.5b2eefcc03d5@nixpkgs.nixlore.dev>
References: <277687@nixpkgs.nixlore.dev> <277687.patch.5b2eefcc03d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277687#discussion_r1438565338
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -53,7 +48,10 @@ stdenv.mkDerivation rec {
>      MULTIARC = withMultiArc;
>      NETROCKS = withNetRocks;
>      PYTHON = withPython;
> -  };
> +  } ++ lib.optional withPython [
> +    "-DVIRTUAL_PYTHON=python"
> +    "-DVIRTUAL_PYTHON_VERSION=python"
> +  ];

```nix
cmakeFlags = [
  (lib.cmakeBool "TTYX" withTTYX)
  (lib.cmakeBool "USEWX" withGUI)
  (lib.cmakeBool "USEUCD" withUCD)
  (lib.cmakeBool "COLORER" withColorer)
  (lib.cmakeBool "MULTIARC" withMultiArc)
  (lib.cmakeBool "NETROCKS" withNetRocks)
  (lib.cmakeBool "PYTHON" withPython)
] ++ lib.optionals withPython [
  (lib.cmakeFeature "VIRTUAL_PYTHON" "python")
  (lib.cmakeFeature "VIRTUAL_PYTHON_VERSION" "python")
];
```
