From: "croots" <croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Mon, 12 May 2025 17:17:42 +0000
Message-ID: <397587.rc2085121518@nixpkgs.nixlore.dev>
In-Reply-To: <397587.rc2068509795@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.rc2068509795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2085121518
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    # Copy over binaries
> +    make install
> +    # Make wrappers
> +    wrapProgram $out/bin/breseq --prefix PATH : ${which}/bin:${ghostscript}/bin:${R}/bin:${bowtie2}/bin
> +    wrapProgram $out/bin/gdtools --prefix PATH : ${which}/bin:${ghostscript}/bin:${R}/bin:${bowtie2}/bin

Is there an example of using `wrapProgram` with `getExe`? Simply replacing what I have here with `getExe` calls breaks the wrapper, I think because PATHs usually point to folders. `makeBinPath` maybe?
