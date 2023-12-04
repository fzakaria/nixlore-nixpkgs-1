From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Mon, 04 Dec 2023 06:06:43 +0000
Message-ID: <271863.c1837900239@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1837900239
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With cuda we'll have to see how much it bloats closure size. Is it actually required though? HW transcode should only require cuvid, no?
> > I don't think you need opencl to HW transcode either.
> 
> Jellyfin's [hardware acceleration](https://jellyfin.org/docs/general/administration/hardware-acceleration/) covers all the major GPUs, and OpenCL is one of the options for HDR-to-SDR tonemapping on Intel and AMD hardware ([I was previously told to add opencl for this reason](https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1159834814)).
> 
> CUDA [was also previously requested by the upstream maintainers](https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067), and [seems to be used](https://github.com/jellyfin/jellyfin/blob/1d5fbd772abe21ab8b1e9e8607395be51a9d5823/MediaBrowser.MediaEncoding/Encoder/EncoderValidator.cs#L99-L103) for tonemapping, subtitle burn-in, etc.
> 
> @nyanmisaka could probably answer any jellyfin-ffmpeg question better than me 🙂 (hope they don't mind the mention).

CUDA and OpenCL are act as the off-screen 2D image processor to run the programmable kernel/shader to modify (pixel format conversion/HDR tone-mapping/subtitle-burn-in) the HW decoded video before sending it to the HW encoder. Imagine not having OpenGL on a Linux desktop, or DirectX on Windows, it would be a disastrous GUI experience.
