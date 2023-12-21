From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 21 Dec 2023 12:28:55 +0000
Message-ID: <273740.rc1434011760@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1433353267@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1433353267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1434011760
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,56 @@
> [...]
> +  + ''
> +    makeWrapper ${lib.getBin tectonic-unwrapped}/bin/tectonic $out/bin/tectonic \
> +      --prefix PATH : "${lib.getBin biber-for-tectonic}/bin"
> +    ln -s $out/bin/tectonic $out/bin/nextonic
> +  '';
> +
> +  meta = tectonic-unwrapped.meta // {
> +    description = "Tectonic Tex/LaTeX engine, wrapped with a compatible biber";

> Nit: same as above, either `TeX` or `tex`.

Done (for both)!
