From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL doesn't work with Nvidia
Date: Mon, 08 Jul 2024 21:43:09 +0000
Message-ID: <325378.c2215399309@nixpkgs.nixlore.dev>
In-Reply-To: <325378@nixpkgs.nixlore.dev>
References: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2215399309
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats quite a lot of custom parameters for the nvidia kernel module...

Lets validate some things:
- `ls -la /run/opengl-driver/etc/OpenCL/vendors/`
  - content of `nvidia.icd` if it exists
-  `__RM_ENABLE_VERBOSE_OUTPUT=1 clinfo` to see if the driver is having trouble
- `LD_DEBUG=libs clinfo` very noisy, but should show clinfo loading the nvidia driver if it is working.
