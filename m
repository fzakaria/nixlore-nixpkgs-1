From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Mon, 12 Aug 2024 20:20:57 +0000
Message-ID: <302761.rc1714323709@nixpkgs.nixlore.dev>
In-Reply-To: <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev> <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#discussion_r1714323709
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakoune-lsp/package.nix b/pkgs/by-name/ka/kakoune-lsp/package.nix
> @@ -1,34 +1,37 @@
> [...]
> -  buildInputs = [ perl ] ++ lib.optionals stdenv.isDarwin [ CoreServices Security SystemConfiguration ];
> -
>    patches = [
> -    ./Use-full-Perl-path.patch
> +    (substituteAll {
> +      src = ./Hardcode-perl.patch;
> +      perl = lib.getExe perl;
> +    })

- https://github.com/NixOS/nixpkgs/issues/237216
- https://github.com/NixOS/nixpkgs/pull/301350

```suggestion
    (replaceVars ./Hardcode-perl.patch { inherit perl; })
```
