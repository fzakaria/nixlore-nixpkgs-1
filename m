From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 12:57:33 +0000
Message-ID: <273740.rc1425319455@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425319455
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ## https://github.com/tectonic-typesetting/tectonic/releases/tag/tectonic%400.7.0
> +  postBuild = ''
> +    wrapProgram $out/bin/tectonic \
> +      --prefix PATH : "${lib.getBin biber}/bin"
> +    makeBinaryWrapper "${lib.getBin biber}/bin/biber" \
> +      $out/bin/biber-${biber.version}
> +  '';
> +  ## the biber executable is exposed as `biber-${biber.version}`

Why do you do that? Is this what Tectonic expects? I had good experience with Tectonic simply finding `biber` in it's `$PATH`, and runs successfully if it's of the correct version.
