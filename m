From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Fri, 19 Apr 2024 09:46:13 +0000
Message-ID: <305096.rc1572118140@nixpkgs.nixlore.dev>
In-Reply-To: <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1572118140
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    substituteInPlace $src/Makefile --replace-fail "install -D -m 0644 xmltoman.1" "#install -D -m xmltoman.1"
> +    substituteInPlace $src/Makefile --replace-fail "install -D -m 0644 xmlmantohtml.1" "#install -D -m xmlmantohtml.1"
> +    substituteInPlace $src/Makefile --replace-fail "./xmltoman" "#./xmltoman"
> +    substituteInPlace $src/Makefile --replace-fail "prefix=/usr/local" "prefix=$out/usr/local"
> +    chmod 0755 $src/xmltoman
> +    chmod 0755 $src/xmlmantohtml
> +    cd $src
> +    ${perl}/bin/perl xmltoman xml/xmltoman.1.xml > $out/usr/local/man/man1/xmltoman.1.gz

```suggestion
    perl xmltoman xml/xmltoman.1.xml > $out/usr/local/man/man1/xmltoman.1.gz
```

Will break cross compilation
