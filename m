From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-clash: init at 1.8.9
Date: Mon, 28 Oct 2024 16:16:38 +0000
Message-ID: <351924.rc1819358842@nixpkgs.nixlore.dev>
In-Reply-To: <351924.patch.1477a974e29e@nixpkgs.nixlore.dev>
References: <351924@nixpkgs.nixlore.dev> <351924.patch.1477a974e29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351924#discussion_r1819358842
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-clash/package.nix b/pkgs/by-name/gu/gui-for-clash/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    })
> +  ];
> +
> +  postUnpack = ''
> +    cp -r ${frontend} $sourceRoot/frontend/dist
> +  '';
> +
> +  patchPhase = ''

Move this to `postPatch`, as overriding `patchPhase` will invalidate `patches`
