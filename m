From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 24 Oct 2023 23:24:53 +0000
Message-ID: <263048.rc1370934099@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1370930367@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1370930367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1370934099
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13986,6 +13999,10 @@ self: super: with self; {
>        if pkgs.config.cudaSupport
>        then pkgs.magma-cuda-static
>        else pkgs.magma;
> +    openai-triton =
> +      if pkgs.config.cudaSupport
> +      then self.openai-triton-cuda
> +      else self.openai-triton;

Also maybe don't take heed of the magma snippet right above, it probably needs to be moved into the expression itself, so as to make overlays less fragile
