From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Tue, 02 Apr 2024 12:26:57 +0000
Message-ID: <300764.c2031910187@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#issuecomment-2031910187
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the release notes of amf there is experimental support for RADV and full support for pro drivers.
> 
> https://github.com/GPUOpen-LibrariesAndSDKs/AMF/releases/tag/v1.4.33

That's cool! However, we still need `libamfrt64.so` from the AMDGPU-PRO release. On traditional distros, it would get installed via 

> sudo amdgpu-install -y --usecase=amf
> https://github.com/GPUOpen-LibrariesAndSDKs/AMF/wiki/Driver%20Linux

I attempted to hack this together (use the lib from AMDGPU-PRO, but not the driver itself) on my 23.11 machine via:

```nix
{
  hardware.opengl = {
    driSupport32Bit = true; # Steam, etc.
    enable = true;

    extraPackages = with pkgs; [
      rocmPackages.clr
      rocmPackages.clr.icd

      # added this
      (pkgs.runCommandNoCC "libamfrt" { } ''
        mkdir -p $out/lib
        cp ${config.boot.kernelPackages.amdgpu-pro}/opt/amdgpu-pro/lib/libamfrt* $out/lib
        ln -s $out/lib/libamfrt64.so{,.1}
      '')
    ];
  };
}
```

but no luck:

```console
$ ./ffmpeg-amf/bin/ffmpeg -hide_banner -loglevel warning -i ~/Downloads/bigbuck_bunny_8bit_15000kbps_1080p_60.0fps_h264.mp4 -c:v h264_amf out.mp4
zsh: segmentation fault (core dumped)
```

Per https://github.com/GPUOpen-LibrariesAndSDKs/AMF/issues/457 , this might need more shared libraries, a newer Mesa, etc... :face_exhaling:
