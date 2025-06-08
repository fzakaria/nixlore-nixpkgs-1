From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat-unwrapped: add shell completions
Date: Sun, 08 Jun 2025 14:12:47 +0000
Message-ID: <415029.rc2134714702@nixpkgs.nixlore.dev>
In-Reply-To: <415029.rc2134712999@nixpkgs.nixlore.dev>
References: <415029@nixpkgs.nixlore.dev> <415029.rc2134712999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415029#discussion_r2134714702
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
> @@ -2,20 +2,33 @@
> [...]
> +  ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd mcat \
> +      --bash <($out/bin/mcat --generate bash) \
> +      --fish <($out/bin/mcat --generate fish) \
> +      --zsh <($out/bin/mcat --generate zsh)
> +  '';

But doesn't `buildPackages.mcat` reference the `mcat` package which itself references the `mcat-unwrapped` package?

I can't test this branch of the if condition myself
