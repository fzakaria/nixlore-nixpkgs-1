From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Thu, 03 Jul 2025 19:48:44 +0000
Message-ID: <420566.rc2183641642@nixpkgs.nixlore.dev>
In-Reply-To: <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2183641642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "pynng"
> +  ];
> +  meta = {
> +    description = "Python bindings for Nanomsg Next Generation.";
> +    homepage = "https://github.com/codypiersall/pynng";
> +    license = lib.licenses.mit;
> +    maintainers = with maintainers; [ afermg ];
> +  };

Please go through the guidelines for new packages once more: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

For example, `meta.platforms` is missing, so this will not be built & cached by hydra right now.

You can also see how CI adds the "rebuild 0" labels, because it doesn't pick up the package to build at all. This will change once you have `meta.platforms` set.
