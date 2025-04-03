From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvino: CPU plugin missing on ARM
Date: Thu, 03 Apr 2025 04:39:58 +0000
Message-ID: <388048.c2774475101@nixpkgs.nixlore.dev>
In-Reply-To: <388048@nixpkgs.nixlore.dev>
References: <388048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388048#issuecomment-2774475101
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I am currently using as a workaround:
```nix
  nixpkgs.overlays = [
    (self: super: {
      openvino = super.openvino.overrideAttrs (prev: {
        cmakeFlags = prev.cmakeFlags ++ [ (lib.cmakeBool "ENABLE_INTEL_CPU" true) ];

        postPatch = ''
          substituteInPlace src/plugins/intel_cpu/thirdparty/ComputeLibrary/SConstruct \
            --replace-fail 'toolchain_prefix + "ar"' '"${pkgs.stdenv.cc.cc}/bin/gcc-ar"' \
            --replace-fail 'toolchain_prefix + "ranlib"' '"${pkgs.stdenv.cc.cc}/bin/gcc-ranlib"'
        '';
      });
    })
  ];
```
