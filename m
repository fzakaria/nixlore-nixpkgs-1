From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pvsneslib: init at 4.2.0
Date: Sun, 31 Mar 2024 21:12:26 +0000
Message-ID: <300270.rc1545803017@nixpkgs.nixlore.dev>
In-Reply-To: <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
References: <300270@nixpkgs.nixlore.dev> <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300270#discussion_r1545803017
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace-fail '$(CFLAGS) $(DEFINES) $(OBJS)' '$(LDFLAGS) $(DEFINES) $(OBJS)'
> +
> +    substituteInPlace tools/snestools/Makefile\
> +      --replace-fail '-Wno-format' ' '
> +
> +    substituteInPlace tools/snesbrr/brr/Makefile\
> +      --replace-fail 'LDFLAGS ' 'LDFLAGS :=
> +      LDFLAGS '

Why this LDFLAGS after a newline?
