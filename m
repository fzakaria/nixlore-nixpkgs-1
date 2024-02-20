From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Tue, 20 Feb 2024 21:42:47 +0000
Message-ID: <290280.rc1496561314@nixpkgs.nixlore.dev>
In-Reply-To: <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1496561314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    url = "https://dl.packetstormsecurity.net/UNIX/netcat/sbd-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-oVzkaOfgTMEv4mhuCkThIB18Z5hmgdUeJVy6k2KrBnY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "out = sbd" "sbd = sbd" \
> +      --replace \$\(out\) \$\(sbd\)

```suggestion
      --replace-fail "out = sbd" "sbd = sbd" \
      --replace-fail '$(out)' '$(sbd)'
```
