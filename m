From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipv8-rust-tunnels: init at 0.1.18
Date: Fri, 22 Nov 2024 11:06:09 +0000
Message-ID: <306832.rc1853742820@nixpkgs.nixlore.dev>
In-Reply-To: <306832.patch.882379eb94f7@nixpkgs.nixlore.dev>
References: <306832@nixpkgs.nixlore.dev> <306832.patch.882379eb94f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306832#discussion_r1853742820
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  build-system = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
```
