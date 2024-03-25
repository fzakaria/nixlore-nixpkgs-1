From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: 1.23.6 -> 1.24.0
Date: Mon, 25 Mar 2024 23:59:49 +0000
Message-ID: <298783.rc1538383678@nixpkgs.nixlore.dev>
In-Reply-To: <298783.rc1538332487@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev> <298783.rc1538332487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783#discussion_r1538383678
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -83,15 +84,16 @@ stdenv.mkDerivation rec {
> [...]
> +        --replace-fail 'struct (unnamed' '(unnamed struct'
>      done
>    '';
>  
>    makeFlags = [
>      "prefix=$(out)"
>      "shared=yes"
> +    "USE_SONAME=no"

(it sets soname via linker arg here: <https://github.com/ArtifexSoftware/mupdf/blob/1.24.0/scripts/wrap/__main__.py#L1716> and pymupdf uses soname over filename here: <https://github.com/pymupdf/PyMuPDF/blob/1.24.0/setup.py#L638> and <https://github.com/pymupdf/PyMuPDF/blob/1.24.0/pipcl.py#L2267>)
