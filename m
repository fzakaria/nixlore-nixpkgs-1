From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Wed, 08 Jan 2025 09:41:28 +0000
Message-ID: <351678.rc1906894456@nixpkgs.nixlore.dev>
In-Reply-To: <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev> <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#discussion_r1906894456
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agnos/package.nix b/pkgs/by-name/ag/agnos/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "agnos";
> +    rev = "v${version}";
> +    hash = "sha256-hSiJvpTQIbhz/0AFBTvgfRDTqOi9YcDOvln15SksMJs=";
> +  };
> +
> +  cargoHash = "sha256-PuiFzw7TGsTqzLvK5PV8jGBTzvkdh2BKTjeLMOuoUIE=";
> +
> +  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

```suggestion
  buildInputs = [ openssl ];
```
I suspect this is no longer required since the SDK rework.
