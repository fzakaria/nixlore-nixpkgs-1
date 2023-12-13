From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 14:21:43 +0000
Message-ID: <273740.rc1425426684@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1425319455@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1425319455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425426684
X-GitHub-Login: bryango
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

Oh, I think it would be better to expose biber in path; in my own experience, I would often run biber alone (without tectonic) to debug the bib entries. But if this is confusing, then I am okay to drop it. Please advise.
