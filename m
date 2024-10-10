From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-entry-generator: init at 2.7.1
Date: Thu, 10 Oct 2024 02:06:20 +0000
Message-ID: <347402.rc1794468596@nixpkgs.nixlore.dev>
In-Reply-To: <347402.patch.d1adcbf662b2@nixpkgs.nixlore.dev>
References: <347402@nixpkgs.nixlore.dev> <347402.patch.d1adcbf662b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347402#discussion_r1794468596
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
> @@ -15,14 +16,30 @@ buildGoModule rec {
> [...]
> +    "-w"
> +    "-X=github.com/deb-sig/double-entry-generator/pkg/version.VERSION=${version}"
> +    "-X=github.com/deb-sig/double-entry-generator/pkg/version.REPOROOT=github.com/deb-sig/double-entry-generator"
> +    "-X=github.com/deb-sig/double-entry-generator/pkg/version.COMMIT=${src.rev}"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''

Oh, I forgot to add `runHook preInstallCheck` to the beginning and `runHook postInstallCheck` to the end.
