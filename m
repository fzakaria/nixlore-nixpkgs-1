From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2.1
Date: Wed, 20 Nov 2024 08:02:09 +0000
Message-ID: <302861.rc1849795200@nixpkgs.nixlore.dev>
In-Reply-To: <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
References: <302861@nixpkgs.nixlore.dev> <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302861#discussion_r1849795200
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-AMoSiHDKbnVtmNR07sniXruVKH7p/Pl5aey4SF8aMWA=";
> +  };
> +
> +  buildInputs = [
> +    qpdf
> +    libpaper
> +    asciidoc
> +  ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;

The build still fails for some reason:
```
Undefined symbols for architecture x86_64:
  "_iconv", referenced from:
      unicode_string(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>) in pdf-tools.o
  "_iconv_close", referenced from:
      unicode_string(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>) in pdf-tools.o
  "_iconv_open", referenced from:
      unicode_string(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>) in pdf-tools.o
ld: symbol(s) not found for architecture x86_64
```
