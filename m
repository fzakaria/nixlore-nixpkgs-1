From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grap: fix build
Date: Mon, 28 Oct 2024 12:22:51 +0000
Message-ID: <350401.rc1818966591@nixpkgs.nixlore.dev>
In-Reply-To: <350401.rc1818021704@nixpkgs.nixlore.dev>
References: <350401@nixpkgs.nixlore.dev> <350401.rc1818021704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350401#discussion_r1818966591
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
> @@ -38,25 +42,42 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace src/bindings/python/CMakeLists.txt --replace-fail "distutils" "setuptools._distutils"
> +
> +    substituteInPlace src/tools/setup.py --replace-fail "distutils.core" "setuptools"
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace $out/bin/grap --replace-fail "/usr/bin/env python3" "${lib.getExe finalAttrs.python}"
> +    wrapProgram $out/bin/grap --prefix PYTHONPATH : "$out/${finalAttrs.python.sitePackages}"

![image](https://github.com/user-attachments/assets/353a1bea-4f90-4df8-bc64-248775b4552f)

Worked.
