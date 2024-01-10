From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] likwid: init at 5.3.0
Date: Wed, 10 Jan 2024 12:36:35 +0000
Message-ID: <280017.rc1447330088@nixpkgs.nixlore.dev>
In-Reply-To: <280017.patch.f07c5f825635@nixpkgs.nixlore.dev>
References: <280017@nixpkgs.nixlore.dev> <280017.patch.f07c5f825635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280017#discussion_r1447330088
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/likwid/package.nix b/pkgs/by-name/li/likwid/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-wpDlVMQlMSSsKriwVuFO5NI5ZrjJ+/oQuoH3WuVDzk4=";
> +  };
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  preBuild = ''

1. Put this in `postPatch`
2. You should write a patch file instead of rewriting C code
3. Instead of heavy patching, it is easier to put coreutils and gnugrep as buildInputs.
