From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Wed, 01 May 2024 04:03:18 +0000
Message-ID: <307520.rc1585855400@nixpkgs.nixlore.dev>
In-Reply-To: <307520.rc1585525292@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.rc1585525292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1585855400
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    automake
> +  ];
> +
> +  postInstall = ''
> +    set +e
> +    for binary_path in "$out/bin"/*; do
> +      filename=$(basename "$binary_path")
> +      mv "$binary_path" "$out/bin/ax25ms-$filename"

Thank you for the context, that makes a lot of sense! I think a short comment for uninitiated folks would be very helpful here, e.g. `Prefix package programs with package name to indicate package provenance and avoid potential conflict of generic program names like "uploader" that may already exist in $PATH`
