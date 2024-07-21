From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rr: fix cross-compilation
Date: Sun, 21 Jul 2024 22:14:40 +0000
Message-ID: <328973.rc1685821797@nixpkgs.nixlore.dev>
In-Reply-To: <328973.patch.b9206183dc3e@nixpkgs.nixlore.dev>
References: <328973@nixpkgs.nixlore.dev> <328973.patch.b9206183dc3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328973#discussion_r1685821797
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
> @@ -31,14 +40,34 @@ stdenv.mkDerivation rec {
> [...]
> +  preConfigure = ''
> +    substituteInPlace CMakeLists.txt --replace "-flto" ""
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    buildPackages.python3

```suggestion
    python3.pythonOnBuildForHost
```
