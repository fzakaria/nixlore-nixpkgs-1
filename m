From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mim_solvers: fix build
Date: Sun, 29 Dec 2024 08:41:31 +0000
Message-ID: <365910.rc1899087963@nixpkgs.nixlore.dev>
In-Reply-To: <365910.patch.f7f9295a3449@nixpkgs.nixlore.dev>
References: <365910@nixpkgs.nixlore.dev> <365910.patch.f7f9295a3449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365910#discussion_r1899087963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
> @@ -18,16 +18,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "add_project_dependency(eigenpy 2.7.10 REQUIRED)" \
> -      ""
> -  '';
> +  postPatch =
> +    lib.optionalString (!pythonSupport) ''
> +      substituteInPlace CMakeLists.txt --replace-fail \
> +        "add_project_dependency(eigenpy 2.7.10 REQUIRED)" \
> +        ""

```suggestion
      substituteInPlace CMakeLists.txt \
        --replace-fail \
          "add_project_dependency(eigenpy 2.7.10 REQUIRED)" \
          ""
```
