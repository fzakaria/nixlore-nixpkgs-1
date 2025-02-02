From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sun, 02 Feb 2025 07:35:27 +0000
Message-ID: <378350.rc1938424151@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.b857181f83c7@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.b857181f83c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938424151
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxmlxx5/package.nix b/pkgs/by-name/li/libxmlxx5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ninja
> +  ];
> +
> +  buildInputs = [ glibmm ];
> +
> +  propagatedBuildInputs = [ libxml2 ];
> +
> +  doCheck = true;

```suggestion
  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```
https://github.com/NixOS/nixpkgs/blob/c3b4161dac4a30a098a5c35767b1f0b41916d52f/pkgs/stdenv/generic/make-derivation.nix#L286-L288
