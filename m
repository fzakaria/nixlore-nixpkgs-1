From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 23:12:39 +0000
Message-ID: <263048.rc1376891696@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376828352@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376828352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376891696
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

Well, seeing how we already got `torchWithoutCuda` for the same purpose, couldn't hurt too much (and we can always remove it later)
