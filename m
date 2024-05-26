From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imfile: init at 1.1.0
Date: Sun, 26 May 2024 13:38:17 +0000
Message-ID: <314821.rc1615205323@nixpkgs.nixlore.dev>
In-Reply-To: <314821.rc1615161218@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev> <314821.rc1615161218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821#discussion_r1615205323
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

> You have `meta.platforms` defined on line 67, therefore it is impossible to install it on a unsupported platform.

Oh, sorry for mistake. I tested in a wrong way, you are right. Now changed.
