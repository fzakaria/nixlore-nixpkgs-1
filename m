From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 01:51:04 +0000
Message-ID: <368404.rc1898773843@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898725231@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898725231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898773843
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  ];
> +
> +  dontConfigure = true;
> +  # doCheck is set to false because unit tests currently fail inside the Nix sandbox.
> +  doCheck = false;
> +  doInstallCheck = true;
> +
> +  deps = callPackage ./deps.nix { name = "${finalAttrs.pname}-cache-${finalAttrs.version}"; };

The error seems to actually be in deps.nix itself, not in the way it's called here

> pkgs/by-name/gh/ghostty: File deps.nix at line 88 contains the path expression "/."

And sure enough

```nix
artifact = /. + path;
```

Simple solution for now would be to probably just nuke this code path (L86-89) as it appears to be unused anyways

I'd also revert the move to `import` here, as it's not very fun to use
