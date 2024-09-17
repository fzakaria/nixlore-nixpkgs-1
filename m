From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrfutil: reinit at 7.11.1
Date: Tue, 17 Sep 2024 22:46:19 +0000
Message-ID: <327945.rc1764107073@nixpkgs.nixlore.dev>
In-Reply-To: <327945.patch.3289ebc9eaf5@nixpkgs.nixlore.dev>
References: <327945@nixpkgs.nixlore.dev> <327945.patch.3289ebc9eaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327945#discussion_r1764107073
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    mv data/* $out/
> +
> +    wrapProgram $out/bin/nrfutil \

Could you use `patchelf --add-needed` instead? That way we wouldn't need any wrapping.
