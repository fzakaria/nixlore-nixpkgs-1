From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various python dependencies for stable-diffusion-webui
Date: Fri, 17 Nov 2023 04:01:47 +0000
Message-ID: <268015.rc1396680426@nixpkgs.nixlore.dev>
In-Reply-To: <268015.patch.48068f0d1878@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev> <268015.patch.48068f0d1878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015#discussion_r1396680426
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "XPixelGroup";
> +    repo = "BasicSR";
> +    rev = "v${version}";
> +    hash = "sha256-UfwwwF0h0c5oPeGhj0w5Zw2edjPNoQWNG4pKHBwMU2I=";
> +  };

`CodeFormer` vendors a copy which contains some extra files. They're going to collide and I suspect we might want to just keep the copy?
