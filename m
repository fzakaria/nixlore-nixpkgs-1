From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Fri, 26 Jan 2024 19:12:24 +0000
Message-ID: <283860.rc1468046741@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1467036533@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1467036533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468046741
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  in ''
> +    runHook preInstall
> +
> +    mkdir -p $out $out/bin
> +    dpkg -x $src $out
> +    mv $out/opt/Moneydance/lib $out/libexec
> +    rm -rf $out/opt
> +    makeWrapper ${jdk}/bin/java $out/bin/moneydance --add-flags "${flags}"

Thanks @ambroisie. Experimentally, the thing I did _does_ work, but I actually like your version better for its clarity. What I did relies on rather specific and non-obvious behavior of makeWrapper.

While I've got you, can you help me figure out the error in https://gist.github.com/GrahamcOfBorg/5bd5b2c7f7b233bd83a32bab92efcf12 ? I assume my override is broken somehow, but I'm stumped. `nix-build -A moneydance` works locally. Does this mean my override trick is incompatible with `pkgs/by-name`?
