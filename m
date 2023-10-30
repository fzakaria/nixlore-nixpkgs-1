From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 21:36:29 +0000
Message-ID: <263048.rc1376828352@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376828352
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14060,6 +14070,7 @@ self: super: with self; {
>  
>    torchWithRocm = self.torch.override {
>      magma = pkgs.magma-hip;
> +    openai-triton = self.openai-triton;

no-op? Also I wonder what happens if `config.cudaSupport = true`, because then `openai-triton = openai-triton-cuda` I guess?
