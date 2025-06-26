From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: use finalAttrs, cleanup
Date: Thu, 26 Jun 2025 10:22:02 +0000
Message-ID: <420172.rc2168730369@nixpkgs.nixlore.dev>
In-Reply-To: <420172.rc2168696769@nixpkgs.nixlore.dev>
References: <420172@nixpkgs.nixlore.dev> <420172.rc2168696769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420172#discussion_r2168730369
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -98,10 +95,7 @@ buildGoModule rec {
>          "TestDuplicateHook"
>        ];
>      in
> -    [
> -      "-skip"
> -      "${builtins.concatStringsSep "|" skippedTests}"
> -    ];
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

Just aligning it with https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests
