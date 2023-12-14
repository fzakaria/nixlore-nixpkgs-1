From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 14:56:35 +0000
Message-ID: <273740.rc1426832790@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1426832790
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # https://github.com/tectonic-typesetting/tectonic/releases/tag/tectonic%400.7.0
> +  postBuild = ''
> +    wrapProgram $out/bin/tectonic \
> +      --prefix PATH : "${lib.getBin biber-for-tectonic}/bin"
> +    makeBinaryWrapper "${lib.getBin biber-for-tectonic}/bin/biber" \
> +      $out/bin/biber-${biber-for-tectonic.version}
> +  '';
> +  # the biber executable is exposed as `biber-${biber.version}`

I'm sorry but I still don't understand this...
