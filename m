From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgmodeler: add darwin build
Date: Wed, 10 Apr 2024 04:07:49 +0000
Message-ID: <301513.rc1558811535@nixpkgs.nixlore.dev>
In-Reply-To: <301513.patch.4909d05aaabc@nixpkgs.nixlore.dev>
References: <301513@nixpkgs.nixlore.dev> <301513.patch.4909d05aaabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301513#discussion_r1558811535
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
> @@ -21,16 +23,34 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/bin
> +    for item in pgmodeler pgmodeler-{cli,se,ch}
> +    do
> +      ln -s $out/Applications/pgModeler.app/Contents/MacOS/$item $out/bin
> +    done
> +  '';
> +
> +  dontWrapQtApps = lib.optional stdenv.isDarwin true;

```suggestion
  dontWrapQtApps = stdenv.isDarwin;
```

LGTM otherwise.
