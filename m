From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wslay: fix package
Date: Tue, 26 Mar 2024 08:55:23 +0000
Message-ID: <298958.rc1538815720@nixpkgs.nixlore.dev>
In-Reply-To: <298958.patch.9b795711fa45@nixpkgs.nixlore.dev>
References: <298958@nixpkgs.nixlore.dev> <298958.patch.9b795711fa45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298958#discussion_r1538815720
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
> @@ -12,22 +20,21 @@ stdenv.mkDerivation rec {
>    };
>  
>    strictDeps = true;
> +  postPatch = ''
> +    sed -i 's!add_stylesheet!add_css_file!' doc/sphinx/conf.py.in
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace doc/sphinx/conf.py.in \
      --replace-fail "add_stylesheet" "add_css_file"
  '';
```

[substituteInPlace](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#substitute-infile-outfile-subs-fun-substitute) is preferred for regex-free substitutions.
