From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Tue, 30 Apr 2024 21:05:23 +0000
Message-ID: <307520.rc1585525292@nixpkgs.nixlore.dev>
In-Reply-To: <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1585525292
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

❓ What is the purpose of prefixing all installed binaries with `ax25ms`?
