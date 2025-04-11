From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.145.0 -> 0.146.1
Date: Fri, 11 Apr 2025 01:11:14 +0000
Message-ID: <397795.rc2038649813@nixpkgs.nixlore.dev>
In-Reply-To: <397795.patch.d4dac7d86505@nixpkgs.nixlore.dev>
References: <397795@nixpkgs.nixlore.dev> <397795.patch.d4dac7d86505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397795#discussion_r2038649813
X-GitHub-Login: kachick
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

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
```

Why did you change this line from using mainProgram? It seems to produce the same result, and I think the old code is clearer.
