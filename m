From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Wed, 05 Feb 2025 19:03:47 +0000
Message-ID: <379331.rc1943520351@nixpkgs.nixlore.dev>
In-Reply-To: <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1943520351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ]
> +  );
> +
> +  fixupPhase = ''
> +    patchShebangs $out/bin
> +
> +    wrapProgram $out/bin/rofi-network-manager \
> +      --prefix PATH : "$wrapperPath" \

```suggestion
      --prefix PATH : "${wrapperPath}" \
```
