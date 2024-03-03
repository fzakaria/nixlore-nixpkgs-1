From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 03 Mar 2024 15:12:45 +0000
Message-ID: <291897.rc1510295909@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1510295909
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -1,49 +1,63 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [
> -    installShellFiles
> -    pkg-config
> -  ];
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +  buildInputs = [ libftdi1 libusb1 ]

Use one line per package
