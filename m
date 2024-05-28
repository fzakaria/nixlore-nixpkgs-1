From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 28 May 2024 21:54:58 +0000
Message-ID: <268378.rc1617932513@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1617932513
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    #   else torch
> +    # )
> +    # torchsde
> +    torchvision-bin
> +    # torchaudio
> +    (transformers.override { torch = pytorch-bin; })
> +    (safetensors.override { torch = pytorch-bin; })
> +    (accelerate.override { torch = pytorch-bin; })

Regarding `pytorch-bin`: we should abstain from referring to `pytorch-bin` directly and from using ad hoc overrides like that. Instead, we should consistently refer to Nixpkgs' attributes, so that users can expect their overlays to actually have effect.

If a particular user decides to use pytorch-bin they'll just import nixpkgs with something like `{ overlays = [(final: prev: { pythonPackagesExtensions = [ (py-fin: py-pre: { torch = py-fin.pytorch-bin; }) ]; })];`
