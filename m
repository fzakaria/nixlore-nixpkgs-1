From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sun, 01 Dec 2024 17:49:46 +0000
Message-ID: <323382.rc1864967329@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1864967329
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ":"
> +    "${lib.makeBinPath [ p7zip ]}"
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/kcc "''${qtWrapperArgs[@]}"
> +  '';
> +

I think you can add in the `passthru.updateScript` section to enable automatic updates.

```suggestion
  passthru = {
    updateScript = nix-update-script { };
  };
```
