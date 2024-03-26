From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: 1.23.6 -> 1.24.0
Date: Tue, 26 Mar 2024 00:29:11 +0000
Message-ID: <298783.rc1538410513@nixpkgs.nixlore.dev>
In-Reply-To: <298783.rc1538332487@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev> <298783.rc1538332487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783#discussion_r1538410513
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

> @lilyinstarlight Let me express myself more clearly. If I don't set `USE_SONAME=no` I expect there to be a versioned shared library and a non-versioned link to it, because of the makefile snippet I shared above. However that link is never created. I don't understand why.

Ohhh, yeah that's because it's not added in the `postInstall`, apologies for misunderstanding 😅

https://github.com/NixOS/nixpkgs/blob/4a3db5a7999aff6fb1dfcd9c33a5cfb64dd8770e/pkgs/applications/misc/mupdf/default.nix#L170
