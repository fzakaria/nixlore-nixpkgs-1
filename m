From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sun, 09 Jun 2024 20:58:16 +0000
Message-ID: <311811.rc1632391211@nixpkgs.nixlore.dev>
In-Reply-To: <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1632391211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -61,6 +64,12 @@ stdenv.mkDerivation rec {
>      install -m 0644 -D watch.1 $out/share/man/man1/watch.1
>    '';
>  
> +  # no obvious exec in documented arguments; haven't trawled source
> +  # to figure out what exec binlore hits on
> +  passthru.binlore = (binlore.synthesize procps ''

Why parenthesize?
