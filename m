From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:08:51 +0000
Message-ID: <367695.rc1981365714@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.6ce5d855e2cc@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.6ce5d855e2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981365714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -149,6 +151,13 @@ goBuild {
>        ROCM_PATH = rocmPath;
>        CLBlast_DIR = "${clblast}/lib/cmake/CLBlast";
>        HIP_PATH = rocmPath;
> +      CFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
> +      CXXFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
> +    }
> +    // lib.optionalAttrs (enableRocm && (rocmPackages.clr.localGpuTargets or false) != false) {

```suggestion
    // lib.optionalAttrs (enableRocm && (rocmPackages.clr.localGpuTargets or false)) {
```
