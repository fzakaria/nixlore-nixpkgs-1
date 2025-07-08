From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kazv: 0.5.0 -> 0.6.0 (and dependencies)
Date: Tue, 08 Jul 2025 12:13:00 +0000
Message-ID: <422739.rc2192343360@nixpkgs.nixlore.dev>
In-Reply-To: <422739.patch.d48d23b27b5f@nixpkgs.nixlore.dev>
References: <422739@nixpkgs.nixlore.dev> <422739.patch.d48d23b27b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422739#discussion_r2192343360
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    perl
> +    rustPlatform.cargoSetupHook
> +    rustc
> +  ];
> +
> +  makeFlags = [ "-Ccpp" ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];

```suggestion
  installFlags = [ "PREFIX=${placeholder "out"}" ];
```

And unsure if this is an instance of it, but sometimes if you only put this in `installFlags` instead of `makeFlags`, some cmake or pkg-config files are not generated correctly.
