From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Mon, 01 Apr 2024 10:55:11 +0000
Message-ID: <299773.c2029578563@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-2029578563
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Lastly try with `NVD_LOG=1` which enables additional logging in the `nvidia-vaapi` driver.
> 
> Here we go:
> 
> ```
>     258345.731480139 [358758-358758] ../src/vabackend.c:2140       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 31
>     258345.731490098 [358758-358758] ../src/vabackend.c:2149       __vaDriverInit_1_0 Now have 0 (0 max) instances
>     258345.731492161 [358758-358758] ../src/vabackend.c:2172       __vaDriverInit_1_0 Selecting EGL backend
>     258345.736015606 [358758-358758] ../src/backend-common.c:  31            isNvidiaDrmFd Invalid driver for DRM device: amdgpu
>     258345.736020805 [358758-358758] ../src/vabackend.c:2200       __vaDriverInit_1_0 Exporter failed
> ```
> 
> interestingly it references amdgpu in the output...

I suspect chromium is explicitly blacklisting the NVIDIA GPU and thus passing the other device to libva. Which then leads to that check failing inside the libva driver.
