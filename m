From: "K4rlosReyes" <K4rlosReyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.lightgbm: failed to build
Date: Fri, 31 Jan 2025 17:35:48 +0000
Message-ID: <377755.c2627877721@nixpkgs.nixlore.dev>
In-Reply-To: <377755@nixpkgs.nixlore.dev>
References: <377755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377755#issuecomment-2627877721
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the GPU support, I have modified the package locally and by setting gpuSupport to false I was able to build it, so a solution when building the lightgbm package would be the following:
```
      ...
      let
        customLightGBM = pkgs.python312Packages.lightgbm.override {
          gpuSupport = false;  # Disable GPU support
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            customLightGBM
          ];
        };
      }
     ...
```
