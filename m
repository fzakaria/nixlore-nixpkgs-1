From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.145.0 -> 0.146.1
Date: Fri, 11 Apr 2025 15:07:11 +0000
Message-ID: <397795.rc2039734089@nixpkgs.nixlore.dev>
In-Reply-To: <397795.rc2038649813@nixpkgs.nixlore.dev>
References: <397795@nixpkgs.nixlore.dev> <397795.rc2038649813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397795#discussion_r2039734089
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -69,13 +69,13 @@ buildGoModule rec {
>      versionCheckHook
>    ];
>    doInstallCheck = true;
> -  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgram = "${placeholder "out"}/bin/hugo";

> I mean if we should change all instances of `$out/bin/hugo` in `postInstall` to `$out/bin/${finalAttrs.meta.mainProgram}`

No don't, keep the string hugo everywhere, meta.mainProgram or pname are not meant to be reused.
