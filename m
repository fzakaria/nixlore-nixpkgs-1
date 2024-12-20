From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Fri, 20 Dec 2024 00:11:08 +0000
Message-ID: <360662.rc1893283069@nixpkgs.nixlore.dev>
In-Reply-To: <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1893283069
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,253 @@
> [...]
> +    };
> +  };
> +  libwemeetwrap = stdenv.mkDerivation {
> +    pname = "libwemeetwrap";
> +    version = "1.0";
> +
> +    src = fetchgit {
> +      url = "https://aur.archlinux.org/wemeet-bin.git";

Let me see if I understand this correctly: someone in Arch created a C code that basically seems to patch some functions/symbols inside the binary? This is what I understand from a quick look here: https://aur.archlinux.org/cgit/aur.git/tree/wrap.c?h=wemeet-bin.

That's... Some dedication I think.
