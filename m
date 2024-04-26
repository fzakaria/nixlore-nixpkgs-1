From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 21:26:26 +0000
Message-ID: <301354.rc1581554188@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.3157d7286053@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.3157d7286053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581554188
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/package.nix b/pkgs/by-name/li/libiconv-darwin/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  postInstall = lib.optionalString stdenv.isDarwin ''
> +    ${stdenv.cc.targetPrefix}install_name_tool "$out/lib/libiconv.2.dylib" \
> +      -change '@rpath/libcharset.1.dylib' "$out/lib/libcharset.1.dylib"
> +  '';
> +
> +  # Tests have to be run in `installCheckPhase` because libiconv expects to `dlopen`
> +  # modules from `$out/lib/i81n`.

```suggestion
  # modules from `$out/lib/i18n`.
```
