From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 07:54:18 +0000
Message-ID: <354936.c2466628369@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466628369
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu The following are the minimum required options in our build script.

VPL (libvpl) is highly recommended instead of the legacy MediaSDK (libmfx). MediaSDK has lost maintenance from Intel and has known security risks. See also `[IMPORTANT] Discontinuation of Media SDK Project` in https://github.com/Intel-Media-SDK/MediaSDK

```
CONFIG := --prefix=${TARGET_DIR} \
	--target-os=linux \
	--extra-version=Jellyfin \
	--disable-doc \
	--disable-ffplay \
	--disable-ptx-compression \
	--disable-static \
	--disable-libxcb \
	--disable-sdl2 \
	--disable-xlib \
	--enable-lto \
	--enable-gpl \
	--enable-version3 \
	--enable-shared \
	--enable-gmp \
	--enable-gnutls \
	--enable-chromaprint \
	--enable-opencl \
	--enable-libdrm \
	--enable-libxml2 \
	--enable-libass \
	--enable-libfreetype \
	--enable-libfribidi \
	--enable-libfontconfig \
	--enable-libharfbuzz \
	--enable-libbluray \
	--enable-libmp3lame \
	--enable-libopus \
	--enable-libtheora \
	--enable-libvorbis \
	--enable-libopenmpt \
	--enable-libdav1d \
	--enable-libsvtav1 \
	--enable-libwebp \
	--enable-libvpx \
	--enable-libx264 \
	--enable-libx265 \
	--enable-libzvbi \
	--enable-libzimg \

CONFIG_x86 := --arch=amd64 \
	--enable-libshaderc \
	--enable-libplacebo \
	--enable-vulkan \
	--enable-vaapi \
	--enable-amf \
	--enable-libvpl \
	--enable-ffnvcodec \
	--enable-cuda \
	--enable-cuda-llvm \
	--enable-cuvid \
	--enable-nvdec \
	--enable-nvenc \
```
