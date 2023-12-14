From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 15:27:09 +0000
Message-ID: <273740.rc1426875177@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1426832790@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1426832790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1426875177
X-GitHub-Login: bryango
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

Dropped for simplicity!
