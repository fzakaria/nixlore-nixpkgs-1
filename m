From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-doctr[torch]: init at 0.7.0
Date: Mon, 20 Nov 2023 22:57:55 +0000
Message-ID: <268285.rc1399846307@nixpkgs.nixlore.dev>
In-Reply-To: <268285.patch.46d67ee6b203@nixpkgs.nixlore.dev>
References: <268285@nixpkgs.nixlore.dev> <268285.patch.46d67ee6b203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268285#discussion_r1399846307
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-doctr/default.nix b/pkgs/development/python-modules/python-doctr/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +    # Place headers and binary downloads in the expected locations
> +    postPatch = ''
> +      mkdir -p data/bindings/headers
> +      tar -xzf ${headers} -C data/bindings/headers
> +      mkdir -p data/linux_x64
> +      cp ${binaries} data/linux_x64/pdfium-linux-x64.tgz
> +      cp ${binaries} pdfium-linux-x64.tgz

Actually an interesting approach, just filling the data cache.
If we add caches for the tarball and the refs, that might be a viable alternative to entirely external data files management. Then offline callers could just hook in at any abstraction stage they like and reuse as much of our code as possible.

(I overlooked that possibility during discussion with @nh2, though shortly afterwards it came to my mind that programatically we don't truly need the `prepared!` target and could go through the cache instead.)
