From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pvsneslib: init at 4.2.0
Date: Sun, 31 Mar 2024 21:11:27 +0000
Message-ID: <300270.rc1545802888@nixpkgs.nixlore.dev>
In-Reply-To: <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
References: <300270@nixpkgs.nixlore.dev> <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300270#discussion_r1545802888
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace tools/816-opt/Makefile\
> +      --replace-fail 'LDFLAGS := -lpthread' 'LDFLAGS :='\
> +      --replace-fail 'LDFLAGS := -pthread' 'LDFLAGS += -pthread'\
> +      --replace-fail 'LDFLAGS += -lpthread -static' '# LDFLAGS += -lpthread -static'
> +
> +    substituteInPlace tools/bin2txt/Makefile tools/gfx2snes/Makefile tools/gfx4snes/Makefile tools/snestools/Makefile tools/816-opt/Makefile tools/tmx2snes/Makefile\

Suggestion for readability:
```suggestion
    substituteInPlace tools/bin2txt/Makefile \
                                    tools/gfx2snes/Makefile \
                                    tools/gfx4snes/Makefile \
                                    tools/snestools/Makefile \
                                    tools/816-opt/Makefile \
                                    tools/tmx2snes/Makefile \
```
