From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_compat: automatically discover libnvrm* on jetsons
Date: Mon, 11 Dec 2023 22:51:58 +0000
Message-ID: <273389.c1851019489@nixpkgs.nixlore.dev>
In-Reply-To: <273389@nixpkgs.nixlore.dev>
References: <273389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389#issuecomment-1851019489
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we were to look into reusing nixos-jetpack's l4t-core and linking these libraries directly, we'd have to just test for compatibility ourselves, over a matrix of jetpack versions for the kernel and for the libraries.

jetpack-nixos is tied to [specific JetPack versions](https://github.com/anduril/jetpack-nixos/blob/74880473fa4f9b69d97d81128de6437d6a068df2/default.nix#L21). If we were to make a NixGL-like launcher, we could instruct users to make sure that they use the appropriate revision of jetpack-nixos for their host JetPack version. Mismatched configurations would be untested and not explicitly supported.

>  your libnvrm* may not be necessarily compatible with the kernel.

The recently released [JetPack 6 Developer Preview](https://developer.nvidia.com/embedded/jetpack-sdk-60dp) has explicit support for upstream kernels. I don't think kernel versions will be of too much concern due to this, as NVIDIA would presumably need to keep ABIs between their kernel and userspace drivers fairly stable so that custom kernels don't constantly break.

> Also note that the legal status of the debs is kind of unclear

That's a good point, but if Anduril are happy with it I'm not terribly concerned. This would be a separate tool, so no issues with Nixpkgs.
