From: "PierreBeucher" <PierreBeucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Tue, 05 Dec 2023 10:37:55 +0000
Message-ID: <272221.c1840482987@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1840482987
X-GitHub-Login: PierreBeucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround by adding a package exposing `libcuda.so.1` to `runtimeDependencies`, though I'm not sure it's the proper way: 

```
sunshineOverride = pkgs.sunshine.overrideAttrs (prev: {
        runtimeDependencies = prev.runtimeDependencies ++ [ 
            pkgs.linuxKernel.packages.linux_zen.nvidia_x11
        ];
    });
```
