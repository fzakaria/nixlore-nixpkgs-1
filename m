From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Mon, 28 Oct 2024 12:06:52 +0000
Message-ID: <326772.rc1818945105@nixpkgs.nixlore.dev>
In-Reply-To: <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1818945105
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp ./s7-nrepl $out/bin/
> +    ln -s $out/bin/s7-nrepl $out/bin/s7
> +
> +    mkdir -p $out/lib
> +    cp ./s7.c ./s7.h $out/lib/

Is it a good idea (from the point of view of compsed environments) to put the sources into `/lib/` as opposed to at least `/lib/s7/` ?

Does anything use the sources at runtime? Because `s7.src` already allows easy access to the sources.
