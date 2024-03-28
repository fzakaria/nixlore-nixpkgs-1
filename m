From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 20:17:01 +0000
Message-ID: <299797.rc1543596159@nixpkgs.nixlore.dev>
In-Reply-To: <299797.rc1543514916@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.rc1543514916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1543596159
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp $src/dstep $out/bin
> +  '';

don't you need to run the phase hooks if you do this?  using postInstall doesn't seem like the worst idea.
