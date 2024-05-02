From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Thu, 02 May 2024 06:28:55 +0000
Message-ID: <307520.rc1587126811@nixpkgs.nixlore.dev>
In-Reply-To: <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1587126811
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    patchShebangs scripts
> +    ./bootstrap.sh
> +  '';
> +
> +  postInstall = ''

I think a comment explaining the purpose of the `postInstall` phase would be very helpful, e.g.:
```suggestion
  # Prefix package programs with package name to indicate package provenance
  # and avoid potential conflict of generic program names like "uploader" that
  # may already exist in $PATH
  postInstall = ''
```
