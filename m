From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Sun, 29 Sep 2024 13:44:04 +0000
Message-ID: <345248.rc1780048962@nixpkgs.nixlore.dev>
In-Reply-To: <345248.patch.27e304c09e47@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev> <345248.patch.27e304c09e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#discussion_r1780048962
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu/package.nix b/pkgs/by-name/wg/wgpu/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      fontconfig
> +    ]
> +    ++ lib.optionals (stdenv.isDarwin) (
> +      with darwin.apple_sdk;
> +      [
> +        CoreServices
> +      ]
> +    );

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin (
      with darwin.apple_sdk.frameworks;
      [
        CoreServices
      ]
    );
```
