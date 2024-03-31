From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pvsneslib: init at 4.2.0
Date: Sun, 31 Mar 2024 21:14:00 +0000
Message-ID: <300270.rc1545803280@nixpkgs.nixlore.dev>
In-Reply-To: <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
References: <300270@nixpkgs.nixlore.dev> <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300270#discussion_r1545803280
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  dontConfigure = true;
> +
> +  postPatch = ''
> +    substituteInPlace tools/816-opt/Makefile\
> +      --replace-fail 'LDFLAGS := -lpthread' 'LDFLAGS :='\
> +      --replace-fail 'LDFLAGS := -pthread' 'LDFLAGS += -pthread'\

```suggestion
    substituteInPlace tools/816-opt/Makefile \
      --replace-fail 'LDFLAGS := -lpthread' 'LDFLAGS :=' \
      --replace-fail 'LDFLAGS := -pthread' 'LDFLAGS += -pthread' \
```
