From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equ: init at 1.2.5
Date: Thu, 07 Aug 2025 02:59:12 +0000
Message-ID: <401394.rc2258769590@nixpkgs.nixlore.dev>
In-Reply-To: <401394.rc2255793874@nixpkgs.nixlore.dev>
References: <401394@nixpkgs.nixlore.dev> <401394.rc2255793874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401394#discussion_r2258769590
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equ/package.nix b/pkgs/by-name/eq/equ/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  # From some reason, wrapping is needed for the GUI - the Go package doesn't
> +  # seem to demand these packages automatically.
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +  postInstall = ''
> +    wrapProgram "$out/bin/equ" --prefix LD_LIBRARY_PATH ":" ${

In order to use `LD_AUDIT`, you will need to build a DSO to handle audit events, and `ld-audit-search-mod` provides such a DSO.

Currently, nixpkgs does not include such a DSO.
