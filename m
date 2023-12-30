From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Sat, 30 Dec 2023 12:36:28 +0000
Message-ID: <269182.rc1438584659@nixpkgs.nixlore.dev>
In-Reply-To: <269182.patch.937e233218b9@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev> <269182.patch.937e233218b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#discussion_r1438584659
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      nodePackages.pnpm
> +      cacert
> +    ];
> +
> +    installPhase = ''
> +      export HOME=$(mktemp -d)
> +      pnpm config set store-dir $out
> +      # cat package.json | jq '.pnpm.supportedArchitectures += { "os": ["linux"], "cpu": ["arm64"] }' | sponge package.json

Is this how you derived the hashes? If so please add a comment indicating how and why to use it.
