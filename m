From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Tue, 29 Apr 2025 04:13:31 +0000
Message-ID: <397587.rc2065403312@nixpkgs.nixlore.dev>
In-Reply-To: <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2065403312
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  installPhase = ''
> +    # Copy over binaries
> +    make install
> +    # Make wrappers
> +    mkdir $out/bin
> +    touch $out/bin/breseq
> +    touch $out/bin/gdtools
> +    echo -e "#! /usr/bin/bash\n\nexport PATH=${which}/bin:${ghostscript}/bin:${R.outPath}/bin:${bowtie2.outPath}/bin:\$PATH\n\nexec $out/unwrapped/bin/breseq \$@" >> $out/bin/breseq

Set `makeWrapper` in nativeBuildInputs and replace this with `wrapProgram $out/bin/breseq --prefix PATH : ...`
