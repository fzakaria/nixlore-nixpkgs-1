From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imfile: init at 1.1.0
Date: Sun, 26 May 2024 11:05:37 +0000
Message-ID: <314821.rc1615161218@nixpkgs.nixlore.dev>
In-Reply-To: <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev> <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821#discussion_r1615161218
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imfile/package.nix b/pkgs/by-name/im/imfile/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    armv7l-linux = fetchurl {
> +      url = buildUrl version "armv7l";
> +      hash = "sha256-vYU0kBIWcJ4yfZf7B4hcB43/fObOgGva5RrHO3GRnyo=";
> +    };
> +  };
> +
> +  host = stdenv.hostPlatform.system;
> +  src = srcs.${host} or (throw "Unsupported system: ${host}");

I think `throw` is unnecessary too.

https://github.com/NixOS/nixpkgs/issues/314224#issuecomment-2132048361
