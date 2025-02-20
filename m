From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flashprog: Clean up a bit
Date: Thu, 20 Feb 2025 06:39:12 +0000
Message-ID: <383481.rc1962939899@nixpkgs.nixlore.dev>
In-Reply-To: <383481.patch.aa649f54890e@nixpkgs.nixlore.dev>
References: <383481@nixpkgs.nixlore.dev> <383481.patch.aa649f54890e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383481#discussion_r1962939899
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/flashprog.nix b/nixos/modules/programs/flashprog.nix
> @@ -10,14 +10,10 @@ let
> [...]
> -      default = false;
> -      description = ''
> -        Installs flashprog and configures udev rules for programmers
> -        used by flashprog.
> -      '';
> -    };
> +    enable = lib.mkEnableOption ''
> +      Installs flashprog and configures udev rules for programmers

This will render "Whether to enable Installs flashprog [...]". I suggest to reword a bit. Also, I think mkEnableOption adds trailing dot.
