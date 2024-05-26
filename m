From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imfile: init at 1.1.0
Date: Sun, 26 May 2024 13:11:41 +0000
Message-ID: <314821.rc1615198443@nixpkgs.nixlore.dev>
In-Reply-To: <314821.rc1615161218@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev> <314821.rc1615161218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821#discussion_r1615198443
X-GitHub-Login: Zh40Le1ZOOB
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

> I think `throw` is unnecessary too.
> 
> [#314224 (comment)](https://github.com/NixOS/nixpkgs/issues/314224#issuecomment-2132048361)

Removing `throw` does still work correctly, but if trying to install it on a unsupported platform, the error repot will be `attribute missing` but not `unsupported platform`. I think this is not good.
