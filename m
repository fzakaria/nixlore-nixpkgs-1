From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smctemp: init at 0.6.0
Date: Sat, 09 Aug 2025 09:44:52 +0000
Message-ID: <394206.rc2264635740@nixpkgs.nixlore.dev>
In-Reply-To: <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
References: <394206@nixpkgs.nixlore.dev> <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394206#discussion_r2264635740
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smctemp/package.nix b/pkgs/by-name/sm/smctemp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.IOKit
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile \
> +      --replace 'CXX := g++' 'CXX := c++' \

```suggestion
      --replace-fail 'CXX := g++' 'CXX := c++' \
```
--replace is outdate
