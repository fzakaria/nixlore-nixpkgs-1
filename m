From: "EzequielRamis" <EzequielRamis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracy: 0.10 -> 0.11.1 + other changes
Date: Wed, 31 Jul 2024 21:32:12 +0000
Message-ID: <328253.rc1699129464@nixpkgs.nixlore.dev>
In-Reply-To: <328253@nixpkgs.nixlore.dev>
References: <328253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328253#discussion_r1699129464
X-GitHub-Login: EzequielRamis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/default.nix b/pkgs/by-name/tr/tracy/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +    stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11"
> +  ) ./dont-use-the-uniformtypeidentifiers-framework.patch;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    pkg-config
> +  ] ++ lib.optionals stdenv.cc.isClang [ stdenv.cc.cc.libllvm ];

Note that `gtk3` is another requirement on linux (https://github.com/wolfpld/tracy/pull/94).
```nix
++ lib.optionals stdenv.isLinux [ gtk3 ];
```
