From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: fix build; switch from qt5 to qt6
Date: Tue, 28 Nov 2023 23:22:17 +0000
Message-ID: <268874.rc1408531902@nixpkgs.nixlore.dev>
In-Reply-To: <268874.patch.e0a6355d722e@nixpkgs.nixlore.dev>
References: <268874@nixpkgs.nixlore.dev> <268874.patch.e0a6355d722e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268874#discussion_r1408531902
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -24,15 +32,42 @@ let cutter = mkDerivation rec {
> [...]
> -  propagatedBuildInputs = [ python3.pkgs.pyside2 ];
> -  buildInputs = [ graphviz qtbase qttools qtsvg qtwebengine rizin python3 ];
> +  patches = [
> +    # tracking: https://github.com/rizinorg/cutter/pull/3268
> +    (fetchpatch {
> +      url = "https://github.com/rizinorg/cutter/commit/3d12ca3aa613d7adc095182a2e556d7de9471145.patch";
> +      hash = "sha256-nisvbOODVPSLjiLOjYH8N7wYeouOB6cZCjF15n3p7UI=";
> +    })

```suggestion
    (fetchpatch {
      name = "cutter-simplify-python-binding-include-handling.patch";
      url = "https://github.com/rizinorg/cutter/compare/7256fbb00e92ab12a24d14a92364db482ed295cb..ca5949d9d7c907185cf3d062d9fa71c34c5960d4.diff";
      hash = "sha256-bqV2FTA8lMNpHBDXdenNx+1cLYa7MH47XKo1YatmLV4=";
    })
```

Use all three commits from upstream PR now
