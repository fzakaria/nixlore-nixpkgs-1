From: "adam-neeley" <adam-neeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Thu, 25 Apr 2024 17:11:30 +0000
Message-ID: <305952.rc1579851212@nixpkgs.nixlore.dev>
In-Reply-To: <305952.rc1576479448@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.rc1576479448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1579851212
X-GitHub-Login: adam-neeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  configureFlags = [ "--prefix=${placeholder "out"}" ];
> +
> +  meta = {
> +    description = "Mathemagix is a free computer algebra and analysis system. It consists of a high level language with a compiler and a series of mathematical libraries, some of which are written in C++.";
> +    homepage = "http://www.mathemagix.org/";
> +    license = lib.licenses.gpl3Only;

Yes, all LICENSE files I've seen specify GPL3.

The LICENSE file in the directory of /mmx/numerix/install-sh is GPL3, so I believe install-sh is in fact GPL3.

While /mmx/configure may not directly specify GPL3, it does state
```
# This configure script is free software; the Free Software Foundation
# gives unlimited permission to copy, distribute and modify it.
```

Clearly the author intended for this software to be freely distributed. Getting ahold of academic researchers is often a difficult task. If people are uneasy about a configuration script or two not being marked as GPL3, perhaps there is a different licensing option we can use.

Personally I think this is a non-issue. I think this package is ready to be merged.
