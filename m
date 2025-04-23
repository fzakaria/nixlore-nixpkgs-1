From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Wed, 23 Apr 2025 13:15:38 +0000
Message-ID: <384975.rc2056032392@nixpkgs.nixlore.dev>
In-Reply-To: <384975.rc2055433603@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.rc2055433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2056032392
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  inherit enableSimgrid;
> +  inherit enableMPI;
> +  inherit enableCUDA;
> +
> +  src = fetchzip {
> +    url = "https://files.inria.fr/starpu/starpu-${finalAttrs.version}/starpu-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-6AjQr+2nSJ/uYjJ6II4vJgxj5nHuvlsLvPGZZv/cU8M=";

Oh, it's because they have duplicated files (`files.html`, `Files.html` will get squashed into one file on MacOS due to its filesystem)
You could fix it by switching to fetchurl (may need to add `tar` to nativeBuildInputs).

```
> find . -printf "%p %f\n" | sort -f -k1 | uniq -Di -f1
./doc/doxygen/html/Files.html Files.html
./doc/doxygen/html/files.html files.html
./doc/doxygen_web_applications/html_web_applications/Files.html Files.html
./doc/doxygen_web_applications/html_web_applications/files.html files.html
./doc/doxygen_web_basics/html_web_basics/Files.html Files.html
./doc/doxygen_web_basics/html_web_basics/files.html files.html
./doc/doxygen_web_extensions/html_web_extensions/Files.html Files.html
./doc/doxygen_web_extensions/html_web_extensions/files.html files.html
./doc/doxygen_web_faq/html_web_faq/Files.html Files.html
./doc/doxygen_web_faq/html_web_faq/files.html files.html
./doc/doxygen_web_installation/html_web_installation/Files.html Files.html
./doc/doxygen_web_installation/html_web_installation/files.html files.html
./doc/doxygen_web_introduction/html_web_introduction/Files.html Files.html
./doc/doxygen_web_introduction/html_web_introduction/files.html files.html
./doc/doxygen_web_languages/html_web_languages/Files.html Files.html
./doc/doxygen_web_languages/html_web_languages/files.html files.html
./doc/doxygen_web_performances/html_web_performances/Files.html Files.html
./doc/doxygen_web_performances/html_web_performances/files.html files.html
```
