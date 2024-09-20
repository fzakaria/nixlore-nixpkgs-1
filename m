From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Fri, 20 Sep 2024 16:08:47 +0000
Message-ID: <341279.rc1768873211@nixpkgs.nixlore.dev>
In-Reply-To: <341279.patch.9e4efdd76b3a@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.patch.9e4efdd76b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1768873211
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klong/package.nix b/pkgs/by-name/kl/klong/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    install -m 555 -Dt $out/bin kg kplot
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    installManPage $docs/*.1
> +    mkdir -p $out/lib/klong
> +    cp lib/*.kg $out/lib/klong

I think this should be in the `installPhase`. Maybe also replace `wrapProgram` here and `install` in `installPhase` with `makeBinaryWrapper`.
