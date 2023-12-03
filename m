From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Sun, 03 Dec 2023 21:15:53 +0000
Message-ID: <271863.c1837602735@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1837602735
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `jellyfin-ffmpeg`: I went over what `ffmpeg --version` in their [official Docker images](https://hub.docker.com/r/jellyfin/jellyfin) reports being configured with, and summarized below in the expandable table.

A few libraries seem to be missing altogether from Nix's FFmpeg, although some of them might not be essential for normal use of Jellyfin.

Jellyfin should not need the "head" support (so we could build without FFplay, Xcb, etc.), but  it does need some stuff that relates to graphics accelerators (CUDA, OpenCL, etc.) to facilitate hardware-accelerated transcoding.

The few interesting cases are where codecs such as AAC and WebP are gated behind the `full` flavor. Other than that, we currently require `full` for GPU acceleration stuff such as libplacebo, opencl, vulkan, as well as a few other libs I'm not familiar with.

Jellyfin-ffmpeg flags vs Nix ffmpeg flavors
| Jellyfin-ffmpeg configure flag    | Nix ffmpeg equivalent | Nix FFmpeg type  |
| --------------------------------- | --------------------- | ---------------- |
| --arch=amd64                      |                       |                  |
| --disable-doc                     | withDocumentation?    | inc. in headless |
| --disable-ffplay                  | buildFfplay = false   | inc. in full     |
| --disable-libxcb                  | withXcb* = false      | inc. in full     |
| --disable-ptx-compression         | N/A, added in j-f.nix |                  |
| --disable-sdl2                    | withSdl2 = false      | inc. in small    |
| --disable-static                  | N/A                   |                  |
| --disable-xlib                    | withXlib = false      | inc. in full     |
| --enable-amf                      | N/A?                  |                  |
| --enable-chromaprint              | N/A, added in j-f.nix |                  |
| --enable-cuda                     | withCuda              | full             |
| --enable-cuda-llvm                | withCudaLLVM          | full             |
| --enable-cuvid                    | withNvdec             | headless         |
| --enable-ffnvcodec                | N/A                   |                  |
| --enable-gmp                      | N/A                   |                  |
| --enable-gnutls                   | withGnutls            | headless         |
| --enable-gpl                      | withGPL               | any              |
| --enable-libass                   | withAss               | headless         |
| --enable-libbluray                | withBluray            | full             |
| --enable-libdav1d                 | withDav1d             | headless         |
| --enable-libdrm                   | withDrm               | headless         |
| --enable-libfdk-aac               | withFdkAac            | full             |
| --enable-libfontconfig            | withFontconfig        | headless         |
| --enable-libfreetype              | withFreetype          | headless         |
| --enable-libfribidi               | withFribidi           | full             |
| --enable-libmfx                   | withMfx               | full             |
| --enable-libmp3lame               | withMp3lame           | headless         |
| --enable-libopenmpt               | withOpenMpt           | full             |
| --enable-libopus                  | withOpus              | headless         |
| --enable-libplacebo               | withLibplacebo        | full             |
| --enable-libshaderc               | N/A                   |                  |
| --enable-libsvtav1                | withSvtav1            | headless         |
| --enable-libtheora                | withTheora            | headless         |
| --enable-libvorbis                | withVorbis            | headless         |
| --enable-libvpx                   | withVpx               | headless         |
| --enable-libwebp                  | withWebp              | full             |
| --enable-libx264                  | withX264              | headless         |
| --enable-libx265                  | withX265              | headless         |
| --enable-libzimg                  | withZimg              | headless         |
| --enable-libzvbi                  | N/A                   |                  |
| --enable-lto                      | N/A                   |                  |
| --enable-nvdec                    | withNvdec             | headless         |
| --enable-nvenc                    | withNvenc             | headless         |
| --enable-opencl                   | withOpencl            | full             |
| --enable-shared                   | N/A                   |                  |
| --enable-vaapi                    | withVaapi             | headless         |
| --enable-version3                 | withGPLv3             | any              |
| --enable-vulkan                   | withVulkan            | full             |
| --extra-libs=-lfftw3f             | ???                   |                  |
| --extra-version=Jellyfin          |                       |                  |
| --prefix=/usr/lib/jellyfin-ffmpeg |                       |                  |
| --target-os=linux                 |                       |                  |
