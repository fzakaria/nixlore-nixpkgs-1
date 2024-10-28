From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 16:01:18 +0000
Message-ID: <351917.rc1819334835@nixpkgs.nixlore.dev>
In-Reply-To: <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev> <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#discussion_r1819334835
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -58,11 +58,17 @@ buildPythonPackage rec {
> [...]
> -    "insightface"
> -    "insightface.app"
> -    "insightface.data"
> -  ];
> +  # aarch64-linux tries to get cpu information from /sys, which isn't available
> +  # inside the nix build sandbox.
> +  pythonImportsCheck =
> +    if stdenv.system == "aarch64-linux" then

please use 
```nix
pythonImportsCheck = lib.optionals (stdenv.system != "aarch64-linux") [
  "insightface"
  "insightface.app"
  "insightface.data"
];
   ```
