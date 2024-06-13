From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 21:15:43 +0000
Message-ID: <319535.rc1638958664@nixpkgs.nixlore.dev>
In-Reply-To: <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638958664
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/wrapper.nix b/pkgs/by-name/na/nautilus/wrapper.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nautilus,
> +  nautilusExtensions,
> +}:
> +
> +symlinkJoin {
> +  name = "nautilus-with-extensions-${nautilus.version}";
> +
> +  paths = [ nautilus ] ++ nautilusExtensions;

We probably ought to check that all paths contain extension directory. Unfortunately, will have to be done at build time, if we do not want to go the way of adding `passthru.nautilusExtension` to every extension package and check that.
