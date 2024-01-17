From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.2.13 -> 1.3.0
Date: Wed, 17 Jan 2024 21:59:38 +0000
Message-ID: <279502.c1897000648@nixpkgs.nixlore.dev>
In-Reply-To: <279502@nixpkgs.nixlore.dev>
References: <279502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279502#issuecomment-1897000648
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the GPU support to work, I think this is what should be added to the derivation.
> 
> ```nix
>   nativeBuildInputs = [
>     addOpenGLRunpath
>   ];
> 
>   postFixup = ''
>     addOpenGLRunPath $out/bin/btop
>   '';
> ```
> 
> That at least makes it work on my system with an Nvidia GPU. I don't have a machine with an AMD to test this on.

I'm on an AMD system and this did not work. I also tried adding `rocm-smi` to `buildInputs` .
