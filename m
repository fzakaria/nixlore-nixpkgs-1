From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.triton-bin (nixpkgs-unstable)
Date: Mon, 28 Oct 2024 21:28:26 +0000
Message-ID: <351717.c2442666814@nixpkgs.nixlore.dev>
In-Reply-To: <351717@nixpkgs.nixlore.dev>
References: <351717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351717#issuecomment-2442666814
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, you can use this overlay

```nix
(final: prev: {
  python312 = prev.python312.override {
    packageOverrides = final: prevPy: {

      triton-bin = prevPy.triton-bin.overridePythonAttrs (oldAttrs: {
        postFixup = ''
          chmod +x "$out/${prev.python312.sitePackages}/triton/backends/nvidia/bin/ptxas"
          substituteInPlace $out/${prev.python312.sitePackages}/triton/backends/nvidia/driver.py \
            --replace \
              'return [libdevice_dir, *libcuda_dirs()]' \
              'return [libdevice_dir, "${prev.addDriverRunpath.driverLink}/lib", "${prev.cudaPackages.cuda_cudart}/lib/stubs/"]'
        '';
      });
    };
  };
  python312Packages = final.python312.pkgs;
})
```
