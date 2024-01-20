From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Sat, 20 Jan 2024 07:00:53 +0000
Message-ID: <277597.rc1460269638@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1460233133@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1460233133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1460269638
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 755 mgitstatus $out/bin/${finalAttrs.pname}
> +    install -Dm 644 mgitstatus.1 $out/share/man/man1/${finalAttrs.pname}.1
> +
> +    runHook postInstall
> +  '';

So this will copy everything from `$src` and put it in `$out`?
