From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Fri, 24 May 2024 15:03:23 +0000
Message-ID: <313358.rc1613623246@nixpkgs.nixlore.dev>
In-Reply-To: <313358.rc1613296469@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.rc1613296469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1613623246
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -4,6 +4,7 @@
>  , bash-completion
>  , pkg-config
>  , perl
> +, withPython ? true, python3

In a certain sense, Python is employed here to create the bindings.
But the bindings would be created anyway - Hydra cache will contain both nbd and the python-nbd.
(IIRC the toPythonModule works mostly like a thin wrapper.)

So I don't see why not to build this bindings unconditionally.
