From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rp: init at 2.1.4
Date: Wed, 19 Mar 2025 18:57:05 +0000
Message-ID: <390159.rc2004056233@nixpkgs.nixlore.dev>
In-Reply-To: <390159.patch.e9682d939c08@nixpkgs.nixlore.dev>
References: <390159@nixpkgs.nixlore.dev> <390159.patch.e9682d939c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390159#discussion_r2004056233
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rp/package.nix b/pkgs/by-name/rp/rp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "rp";
> +  version = "2.1.4";
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +  buildInputs = lib.optionals (stdenv.isLinux) [ stdenv.cc.libc.static ];

The parentheses here are not required AFAIK.

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ stdenv.cc.libc.static ];
```
