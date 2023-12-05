From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 00:21:52 +0000
Message-ID: <266635.rc1414690472@nixpkgs.nixlore.dev>
In-Reply-To: <266635.patch.4119ae605a84@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev> <266635.patch.4119ae605a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#discussion_r1414690472
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -56,29 +67,34 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace "@PYTHON_INSTALL_DIR@" "$out/${python.sitePackages}"
>    '';
>  
>    cmakeFlags = [
>      "-DWITH_GTKDOC=OFF"
>      "-DWITH_HTML=OFF"
> -    "-DWITH_BINDINGS=OFF"
> +    "-DPYTHON_DESIRED=${lib.substring 0 1 python.version}"

```suggestion
    "-DPYTHON_DESIRED=${lib.head (lib.splitString ["."] python.version)}"
```
