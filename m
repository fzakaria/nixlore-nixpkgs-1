From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11-570.144-6.15.drv: fatal error: nv-dmabuf.h: No such file or directory
Date: Fri, 30 May 2025 11:08:05 +0000
Message-ID: <412299.c2922058231@nixpkgs.nixlore.dev>
In-Reply-To: <412299@nixpkgs.nixlore.dev>
References: <412299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412299#issuecomment-2922058231
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #
> # Define CFLAGS that apply to all the NVIDIA kernel modules. EXTRA_CFLAGS
> # is deprecated since 2.6.24 in favor of ccflags-y, but we need to support
> # older kernels which do not have ccflags-y. Newer kernels append
> # $(EXTRA_CFLAGS) to ccflags-y for compatibility.
> #

Seems this compatibility feature was removed in 6.15, nvidia fixed this build failure in `575.57.08`.
I could probably fix it with a substitution hook, but you would then run into #412064.
