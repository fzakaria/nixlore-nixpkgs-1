From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-doctr[torch]: init at 0.7.0
Date: Mon, 20 Nov 2023 23:43:39 +0000
Message-ID: <268285.rc1399871482@nixpkgs.nixlore.dev>
In-Reply-To: <268285.rc1399846307@nixpkgs.nixlore.dev>
References: <268285@nixpkgs.nixlore.dev> <268285.rc1399846307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268285#discussion_r1399871482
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

Wait, though. Caches need version info to be correct, so it would probably add more complexity than it's worth and you might as well use external data files directly.

Also, this made me realize an issue (regression) in the cache logic - existing headers can't be used without a version check, otherwise this would fail to update. I'll fix this shortly, but the fix will break the assumption made by this code.
