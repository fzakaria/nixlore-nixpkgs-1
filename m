From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinact: add shell completions
Date: Tue, 20 May 2025 09:42:01 +0000
Message-ID: <408948.rc2097512578@nixpkgs.nixlore.dev>
In-Reply-To: <408948.rc2097483923@nixpkgs.nixlore.dev>
References: <408948@nixpkgs.nixlore.dev> <408948.rc2097483923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408948#discussion_r2097512578
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -1,31 +1,44 @@
> [...]
> +    installShellFiles
> +  ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd '${mainProgram}' \
> +      --bash <("$out/bin/${mainProgram}" completion bash) \
> +      --zsh <("$out/bin/${mainProgram}" completion zsh) \
> +      --fish <("$out/bin/${mainProgram}" completion fish)

I used to do that too, but after https://github.com/NixOS/nixpkgs/pull/397795#discussion_r2039734089 pointed me in a different direction, I started avoiding `finalAttrs.meta`.

>meta.mainProgram or pname are not meant to be reused.
