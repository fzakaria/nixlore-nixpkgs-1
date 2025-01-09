From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Thu, 09 Jan 2025 00:58:51 +0000
Message-ID: <369861.rc1908051434@nixpkgs.nixlore.dev>
In-Reply-To: <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev> <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861#discussion_r1908051434
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ bash ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp protonhax $out/bin/protonhax
> +
> +    wrapProgram $out/bin/protonhax \
> +      --prefix PATH : ${lib.makeBinPath [ bash ]}

Is this really necessary? Even without this the shebang line is already replaced by the absolute path to bash in the nix store, so you could just run the script directly. Or does the script itself need to invoke bash again?
