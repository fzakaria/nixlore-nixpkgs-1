From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:03:45 +0000
Message-ID: <521762.rc3369298202@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3369298202
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607120345.przh6A1YOfgj7wgbbd4Cfx0tbYWWEUk5ChLFrqqCzLo@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +  vulkan-loader,
> +  nix-update-script,
> +}:
> +
> +let
> +  godot = godot_4_6-mono.overrideAttrs (_old: {
> +    dotnet-sdk = dotnet-sdk_10;
> +  });

You can just pass attrset if you don't use the old attrs.
```suggestion
  godot = godot_4_6-mono.overrideAttrs {
    dotnet-sdk = dotnet-sdk_10;
  };
```
